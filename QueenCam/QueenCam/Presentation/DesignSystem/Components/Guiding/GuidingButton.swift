import SwiftUI

enum GuidingButtonType {
  case frame
  case frameChecked
  case pen
  case penChecked
  case magicPen
  case magicPenChecked
}

struct GuidingButton {
  let role: Role?
  let isActive: Bool
  let isDisabled: Bool
  let tapAction: () -> Void
  let guidingButtonType: GuidingButtonType
  var isLabelHidden = false
  /// 툴의 간격·여백까지 버튼이 터치를 받게 하는 안쪽 여백
  var hitInsets = EdgeInsets()
  var minHeight: CGFloat?

  // Figma 아이콘과 같은 그림 크기가 되는 높이. 에셋에 여백이 있어 그림보다 크다.
  private var symbolHeight: CGFloat { isLabelHidden ? 25.2 : 18.5 }
  private let symbolLabelSpacing: CGFloat = 4
}

extension GuidingButton {
  // 라벨 없는 세로 툴에서 Figma의 아이콘 칸 높이
  private var symbolSlotHeight: CGFloat {
    switch guidingButtonType {
    case .frame, .frameChecked: 18
    case .pen, .penChecked: 21
    case .magicPen, .magicPenChecked: 23
    }
  }

  private var title: LocalizedStringKey {
    switch guidingButtonType {
    case .frame:
      "프레임"
    case .frameChecked:
      "프레임"
    case .pen:
      "펜"
    case .penChecked:
      "펜"
    case .magicPen:
      "매직펜"
    case .magicPenChecked:
      "매직펜"
    }
  }

  private var iconImageResource: ImageResource {
    switch guidingButtonType {
    case .frame:
      return .squareDashed
    case .frameChecked:
      return .squareDashedCheck
    case .pen:
      return .stylusNote
    case .penChecked:
      return .stylusNoteCheck
    case .magicPen:
      return .wandShine
    case .magicPenChecked:
      return .wandShineCheck
    }
  }
}

extension GuidingButton: View {
  var body: some View {
    Group {
      switch self.role {
      case .model:
        Button(action: { tapAction() }) {
          VStack(alignment: .center, spacing: symbolLabelSpacing) {
            Image(iconImageResource)
              .renderingMode(.template)
              .resizable()
              .scaledToFit()
              .frame(height: symbolHeight)
              .frame(width: isLabelHidden ? 24 : nil, height: isLabelHidden ? symbolSlotHeight : nil)

            if !isLabelHidden {
              Text(title)
                .typo(.sfR10)
            }
          }
          .frame(minHeight: minHeight)
          .padding(hitInsets)
          .contentShape(.rect)
          .foregroundStyle(
            isDisabled
              ? (isActive ? .modelDisabled : .disabled)
              : (isActive ? .modelPrimary : .systemWhite)
          )
        }

      case .photographer:
        Button(action: { tapAction() }) {
          VStack(alignment: .center, spacing: symbolLabelSpacing) {
            Image(iconImageResource)
              .renderingMode(.template)
              .resizable()
              .scaledToFit()
              .frame(height: symbolHeight)
              .frame(width: isLabelHidden ? 24 : nil, height: isLabelHidden ? symbolSlotHeight : nil)

            if !isLabelHidden {
              Text(title)
                .typo(.sfR10)
            }
          }
          .frame(minHeight: minHeight)
          .padding(hitInsets)
          .contentShape(.rect)
          .foregroundStyle(
            isDisabled
              ? (isActive ? .photographerDisabled : .disabled)
              : (isActive ? .photographerPrimary : .systemWhite)
          )
        }

      case .none:
        Button(action: { tapAction() }) {
          VStack(alignment: .center, spacing: symbolLabelSpacing) {
            Image(iconImageResource)
              .renderingMode(.template)
              .resizable()
              .scaledToFit()
              .frame(height: symbolHeight)
              .frame(width: isLabelHidden ? 24 : nil, height: isLabelHidden ? symbolSlotHeight : nil)

            if !isLabelHidden {
              Text(title)
                .typo(.sfR10)
            }
          }
          .frame(minHeight: minHeight)
          .padding(hitInsets)
          .contentShape(.rect)
          .foregroundStyle(
            isDisabled
              ? (isActive ? .photographerDisabled : .disabled)
              : (isActive ? .photographerPrimary : .systemWhite)
          )
        }
      }
    }
    .accessibilityLabel(title)
  }
}

#Preview {
  ScrollView {
    VStack(spacing: 32) {
      HStack(alignment: .center, spacing: 40) {
        GuidingButton(role: .none, isActive: false, isDisabled: false, tapAction: {}, guidingButtonType: .frame)
        GuidingButton(role: .none, isActive: false, isDisabled: false, tapAction: {}, guidingButtonType: .frameChecked)

        GuidingButton(role: .none, isActive: false, isDisabled: false, tapAction: {}, guidingButtonType: .pen)
        GuidingButton(role: .none, isActive: false, isDisabled: false, tapAction: {}, guidingButtonType: .penChecked)

        GuidingButton(role: .none, isActive: false, isDisabled: false, tapAction: {}, guidingButtonType: .magicPen)
        GuidingButton(role: .none, isActive: false, isDisabled: false, tapAction: {}, guidingButtonType: .magicPenChecked)
      }

      HStack(alignment: .center, spacing: 40) {
        GuidingButton(role: .model, isActive: true, isDisabled: false, tapAction: {}, guidingButtonType: .frame)
        GuidingButton(role: .model, isActive: true, isDisabled: false, tapAction: {}, guidingButtonType: .frameChecked)

        GuidingButton(role: .model, isActive: true, isDisabled: false, tapAction: {}, guidingButtonType: .pen)
        GuidingButton(role: .model, isActive: true, isDisabled: false, tapAction: {}, guidingButtonType: .penChecked)

        GuidingButton(role: .model, isActive: true, isDisabled: false, tapAction: {}, guidingButtonType: .magicPen)
        GuidingButton(role: .model, isActive: true, isDisabled: false, tapAction: {}, guidingButtonType: .magicPenChecked)
      }

      HStack(alignment: .center, spacing: 40) {
        GuidingButton(role: .photographer, isActive: true, isDisabled: false, tapAction: {}, guidingButtonType: .frame)
        GuidingButton(role: .photographer, isActive: true, isDisabled: false, tapAction: {}, guidingButtonType: .frameChecked)

        GuidingButton(role: .photographer, isActive: true, isDisabled: false, tapAction: {}, guidingButtonType: .pen)
        GuidingButton(role: .photographer, isActive: true, isDisabled: false, tapAction: {}, guidingButtonType: .penChecked)

        GuidingButton(role: .photographer, isActive: true, isDisabled: false, tapAction: {}, guidingButtonType: .magicPen)
        GuidingButton(role: .photographer, isActive: true, isDisabled: false, tapAction: {}, guidingButtonType: .magicPenChecked)
      }

      HStack(alignment: .center, spacing: 40) {
        GuidingButton(role: .model, isActive: true, isDisabled: true, tapAction: {}, guidingButtonType: .frame)
        GuidingButton(role: .model, isActive: true, isDisabled: true, tapAction: {}, guidingButtonType: .frameChecked)

        GuidingButton(role: .model, isActive: true, isDisabled: true, tapAction: {}, guidingButtonType: .pen)
        GuidingButton(role: .model, isActive: true, isDisabled: true, tapAction: {}, guidingButtonType: .penChecked)

        GuidingButton(role: .model, isActive: true, isDisabled: true, tapAction: {}, guidingButtonType: .magicPen)
        GuidingButton(role: .model, isActive: true, isDisabled: true, tapAction: {}, guidingButtonType: .magicPenChecked)
      }

      HStack(alignment: .center, spacing: 40) {
        GuidingButton(role: .photographer, isActive: true, isDisabled: true, tapAction: {}, guidingButtonType: .frame)
        GuidingButton(role: .photographer, isActive: true, isDisabled: true, tapAction: {}, guidingButtonType: .frameChecked)

        GuidingButton(role: .photographer, isActive: true, isDisabled: true, tapAction: {}, guidingButtonType: .pen)
        GuidingButton(role: .photographer, isActive: true, isDisabled: true, tapAction: {}, guidingButtonType: .penChecked)

        GuidingButton(role: .photographer, isActive: true, isDisabled: true, tapAction: {}, guidingButtonType: .magicPen)
        GuidingButton(role: .photographer, isActive: true, isDisabled: true, tapAction: {}, guidingButtonType: .magicPenChecked)
      }

      HStack(alignment: .center, spacing: 40) {
        GuidingButton(role: .photographer, isActive: false, isDisabled: true, tapAction: {}, guidingButtonType: .frame)
        GuidingButton(role: .photographer, isActive: false, isDisabled: true, tapAction: {}, guidingButtonType: .frameChecked)

        GuidingButton(role: .photographer, isActive: false, isDisabled: true, tapAction: {}, guidingButtonType: .pen)
        GuidingButton(role: .photographer, isActive: false, isDisabled: true, tapAction: {}, guidingButtonType: .penChecked)

        GuidingButton(role: .photographer, isActive: false, isDisabled: true, tapAction: {}, guidingButtonType: .magicPen)
        GuidingButton(role: .photographer, isActive: false, isDisabled: true, tapAction: {}, guidingButtonType: .magicPenChecked)
      }
    }
    .padding(.top, 120)
  }
  .frame(maxWidth: .infinity, maxHeight: .infinity)
  .background(.black.opacity(0.9))
}
