//
//  GuidingToolBar.swift
//  QueenCam
//
//  Created by seungchan on 11/2/26.
//

import SwiftUI

extension CameraView {
  struct GuidingToolBar {
    let axis: Axis
    let currentRole: Role?

    let penViewModel: PenViewModel
    let frameViewModel: FrameViewModel

    @Binding var activeTool: ActiveTool?

    /// 눈까리
    @Binding var isRemoteGuideHidden: Bool

    let guidingToolToggle: (_ selectedTool: ActiveTool) -> Void

    // 도구 버튼 토글 애니메이션을 위한 네임스페이스
    @Namespace var toggledToolNamespace
  }
}

extension CameraView.GuidingToolBar {
  var isVertical: Bool {
    axis == .vertical
  }

  var isFrameActive: Bool {
    activeTool == .frame
  }

  var isPenActive: Bool {
    activeTool == .pen
  }

  var isMagicPenActive: Bool {
    activeTool == .maginPen
  }

  var disabledByPeer: Bool {
    frameViewModel.isFrameEnabled && frameViewModel.frameOwnerRole != currentRole
  }

  // 아래 여백 값들은 툴의 간격·여백을 버튼에 나눠 준 것이다. 칸 사이에 빈틈이 없어야 터치가 뒤로 새지 않는다.
  // 세로 기본 툴은 세 칸의 높이를 똑같이 두고, 아이콘 자리는 시안 그대로 둔다.
  private func toolInsets(index: Int, iconTop: CGFloat, iconHeight: CGFloat) -> EdgeInsets {
    if isVertical {
      let cellHeight: CGFloat = 158 / 3
      let top = iconTop - cellHeight * CGFloat(index)
      return EdgeInsets(top: top, leading: 14, bottom: cellHeight - top - iconHeight, trailing: 14)
    }
    return EdgeInsets(top: 10, leading: index == 0 ? 24 : 16, bottom: 12, trailing: index == 2 ? 24 : 16)
  }

  private var primaryInsets: EdgeInsets {
    isVertical
      ? EdgeInsets(top: 22, leading: 14, bottom: 19, trailing: 14)
      : EdgeInsets(top: 10, leading: 24, bottom: 12, trailing: 20)
  }

  private var firstCommandInsets: EdgeInsets {
    isVertical
      ? EdgeInsets(top: 19, leading: 14, bottom: 10.5, trailing: 14)
      : EdgeInsets(top: 10, leading: 20, bottom: 12, trailing: 13)
  }

  private var lastCommandInsets: EdgeInsets {
    isVertical
      ? EdgeInsets(top: 7.5, leading: 14, bottom: 22, trailing: 14)
      : EdgeInsets(top: 10, leading: 13, bottom: 12, trailing: 24)
  }

  // 세로 모음에서 매직펜만 남으면 Figma처럼 원 모양이 된다.
  private var singleInsets: EdgeInsets {
    isVertical
      ? EdgeInsets(top: 15, leading: 14, bottom: 15, trailing: 14)
      : EdgeInsets(top: 10, leading: 24, bottom: 12, trailing: 24)
  }

  // 가로 하위 툴은 구분선 높이만큼 버튼도 커야 칸이 위아래로 꽉 찬다.
  private var primaryMinHeight: CGFloat? {
    isVertical ? nil : 39
  }
}

extension CameraView.GuidingToolBar: View {
  var body: some View {
    Group {
      // 가이드를 선택했을 때 나오는 툴 별 서브 툴바
      if let activeTool {
        switch activeTool {
        case .frame:
          frameSubToolBar
        case .pen:
          penSubToolBar
        case .maginPen:
          magicPenSubToolBar
        }
      } else {
        // 가이드를 아무것도 선택하지 않았을때
        guidingTools
      }
    }
    .glassEffect(.clear, in: .rect(cornerRadius: 99))
    // 눌 수 없는 버튼의 터치가 뒤의 프리뷰로 넘어가지 않게 여기서 받는다.
    .contentShape(.rect(cornerRadius: 99))
    .onTapGesture {}
  }

  /// 어떤 가이딩 툴도 선택하지 않았을 때 나오는 툴바
  var guidingTools: some View {
    let layout = isVertical
      ? AnyLayout(VStackLayout(spacing: 0))
      : AnyLayout(HStackLayout(alignment: .center, spacing: 0))

    return layout {
      // 프레임
      GuidingButton(
        role: currentRole,
        isActive: isFrameActive,
        isDisabled: isRemoteGuideHidden || disabledByPeer,  // 상대가 소유 중이면 시각적으로도 비활성
        tapAction: {
          if isFrameActive {
            frameViewModel.selectedFrameID = nil
            frameViewModel.requestFrameOwnership(false, currentRole)
          } else {
            frameViewModel.requestFrameOwnership(true, currentRole)
          }
        },
        guidingButtonType: .frame,
        isLabelHidden: isVertical,
        hitInsets: toolInsets(index: 0, iconTop: 22, iconHeight: 18)
      )
      .matchedGeometryEffect(id: "frameButton", in: toggledToolNamespace)
      .disabled(disabledByPeer)

      // 펜
      GuidingButton(
        role: currentRole,
        isActive: isPenActive,
        isDisabled: isRemoteGuideHidden,
        tapAction: {
          penViewModel.showFirstToolToast(type: .pen)
          guidingToolToggle(.pen)
          if isPenActive {
            isRemoteGuideHidden = false
          }
        },
        guidingButtonType: .pen,
        isLabelHidden: isVertical,
        hitInsets: toolInsets(index: 1, iconTop: 66, iconHeight: 21)
      )
      .matchedGeometryEffect(id: "penButton", in: toggledToolNamespace)

      // 매직펜
      GuidingButton(
        role: currentRole,
        isActive: isMagicPenActive,
        isDisabled: isRemoteGuideHidden,
        tapAction: {
          penViewModel.showFirstToolToast(type: .magicPen)
          guidingToolToggle(.maginPen)
          if isMagicPenActive {
            isRemoteGuideHidden = false
          }
        },
        guidingButtonType: .magicPen,
        isLabelHidden: isVertical,
        hitInsets: toolInsets(index: 2, iconTop: 113, iconHeight: 23)
      )
      .matchedGeometryEffect(id: "magicPenButton", in: toggledToolNamespace)
    }
  }

  /// 프레임을 선택했을 때 나오는 프레임 서브 툴바
  var frameSubToolBar: some View {
    SubToolBar(axis: axis) {
      GuidingButton(
        role: currentRole,
        isActive: isFrameActive,
        isDisabled: isRemoteGuideHidden || disabledByPeer,
        tapAction: {
          // 프레임 소유권 초기화
          frameViewModel.requestFrameOwnership(false, currentRole)  // 상대편 프레임 비활성화 상태 제거(소유자 해제 전파)
        },
        guidingButtonType: .frameChecked,
        isLabelHidden: isVertical,
        hitInsets: primaryInsets,
        minHeight: primaryMinHeight
      )
      .matchedGeometryEffect(id: "frameButton", in: toggledToolNamespace)
    } commandButtons: {
      // 프레임 추가
      Button(action: {
        if isFrameActive && frameViewModel.frames.isEmpty {
          frameViewModel.addFrame(at: CGPoint(x: 0.24, y: 0.15))
        }
      }) {
        Image(systemName: "plus")
          .font(.system(size: isVertical ? 17 : 18, weight: isVertical ? .regular : .light))
          .frame(width: isVertical ? 24 : nil, height: isVertical ? 20 : 39)
          .foregroundStyle(frameViewModel.frames.isEmpty ? .offWhite : .gray600)
          .padding(.trailing, isVertical ? 0 : 8)
          .padding(firstCommandInsets)
          .contentShape(.rect)
      }
      .disabled(!frameViewModel.frames.isEmpty)

      // 프레임 삭제
      Button(action: {
        frameViewModel.deleteAll()
      }) {
        Image(systemName: "trash")
          .font(.system(size: isVertical ? 17 : 18, weight: isVertical ? .regular : .light))
          .frame(width: isVertical ? 24 : nil, height: isVertical ? 20 : 39)
          .foregroundStyle(frameViewModel.frames.isEmpty ? .gray600 : .offWhite)
          .padding(lastCommandInsets)
          .contentShape(.rect)
      }
      .disabled(frameViewModel.frames.isEmpty)
    }
  }

  /// 펜을 선택했을 때 나오는 펜 서브 툴바
  var penSubToolBar: some View {
    SubToolBar(axis: axis) {
      GuidingButton(
        role: currentRole,
        isActive: isPenActive,
        isDisabled: isRemoteGuideHidden,
        tapAction: {
          guidingToolToggle(.pen)
          if isPenActive {
            isRemoteGuideHidden = false
          } else {
            // 펜툴 비활성화 시 세션 strokes들을 persistedStrokes에 저장
            penViewModel.saveStroke()
          }
        },
        guidingButtonType: .penChecked,
        isLabelHidden: isVertical,
        hitInsets: primaryInsets,
        minHeight: primaryMinHeight
      )
      .matchedGeometryEffect(id: "penButton", in: toggledToolNamespace)
    } commandButtons: {
      // MARK: - 펜 툴바 Undo / clearAll
      PenToolBar(
        penViewModel: penViewModel,
        axis: axis,
        undoInsets: firstCommandInsets,
        eraserInsets: lastCommandInsets
      ) { action in
        switch action {
        case .deleteAll:
          penViewModel.deleteAll()
          penViewModel.showEraseGuidingLineToast()
        case .undo:
          penViewModel.undo()
        }
      }
    }
  }

  /// 매직펜을 선택했을 때 나오는 매직펜 서브 툴바
  var magicPenSubToolBar: some View {
    GuidingButton(
      role: currentRole,
      isActive: isMagicPenActive,
      isDisabled: isRemoteGuideHidden,
      tapAction: {
        guidingToolToggle(.maginPen)
        if isMagicPenActive {
          isRemoteGuideHidden = false
        }
      },
      guidingButtonType: .magicPenChecked,
      isLabelHidden: isVertical,
      hitInsets: singleInsets
    )
    .matchedGeometryEffect(id: "magicPenButton", in: toggledToolNamespace)
  }
}

private extension CameraView.GuidingToolBar {
  struct SubToolBar<PrimaryButton: View, CommandButtons: View>: View {
    let axis: Axis
    @ViewBuilder let primaryButton: () -> PrimaryButton
    @ViewBuilder let commandButtons: () -> CommandButtons

    var body: some View {
      if axis == .vertical {
        VStack(spacing: 0) {
          primaryButton()

          Rectangle()
            .fill(.gray900)
            .frame(width: 22, height: 1)
            .frame(height: 0)  // 선이 툴 높이를 늘리지 않게 한다

          VStack(spacing: 0) {
            commandButtons()
          }
        }
      } else {
        HStack(spacing: 0) {
          primaryButton()

          Rectangle()
            .fill(.gray900)
            .frame(width: 1, height: 39)
            .padding(.top, 10)
            .padding(.bottom, 12)

          HStack(spacing: 0) {
            commandButtons()
          }
        }
      }
    }
  }
}
