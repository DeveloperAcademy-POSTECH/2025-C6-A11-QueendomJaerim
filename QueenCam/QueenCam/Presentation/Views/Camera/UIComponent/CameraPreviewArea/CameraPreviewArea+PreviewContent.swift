//
//  CameraPreviewArea+PreviewContent.swift
//  QueenCam
//
//  Created by 임영택 on 11/16/25.
//

import AVKit
import SwiftUI

extension CameraView.CameraPreviewArea {
  /// 프리뷰 컨텐트 영역. 작가(또는 역할 미선택)에게는 자신의 카메라 프리뷰가, 모델에게는 상대방의 카메라 프리뷰가 표시된다
  @ViewBuilder
  var previewContent: some View {
    if currentMode == .photographer {  // 작가 + Default
      GeometryReader { proxy in
        let feedSize = PhotoAspectRatioGeometry.cameraFeedSize(
          previewWidth: proxy.size.width,
          ratio: cameraViewModel.photoAspectRatio
        )
        // 영상 뷰의 크기를 바꾸면 전환이 끊겨 보여서, 4:3 크기로 두고 16:9 확대는 배율로 보인다.
        let baseFeedSize = PhotoAspectRatioGeometry.cameraFeedSize(previewWidth: proxy.size.width, ratio: .ratio4x3)
        let feedScale = baseFeedSize.width > 0 ? feedSize.width / baseFeedSize.width : 1

        CameraPreview(session: cameraViewModel.cameraManager.session)
          .frame(width: baseFeedSize.width, height: baseFeedSize.height)
          .onCameraCaptureEvent { event in
            if event.phase == .ended {
              if cameraViewModel.isShutterEnabled {
                shutterActionEffect()
                cameraViewModel.capturePhoto()
              }
            }
          }
          .opacity(isShowShutterFlash ? 0 : 1)
          .onTapGesture { location in  // 초점
            isFocused = true
            focusLocation = location
            cameraViewModel.setFocus(point: location)
          }
          .gesture(
            magnificationGesture,
            including: activeTool == .frame ? .none : .all
          )
          .overlay {  // 초점
            if isFocused {
              CameraView.FocusView(position: $focusLocation, previewScale: feedScale)
                .onAppear {
                  withAnimation {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                      self.isFocused = false

                    }
                  }
                }
            }
          }
          // 탭 좌표가 영상 좌표와 같도록 제스처·초점 표시는 배율보다 먼저 붙인다.
          .scaleEffect(feedScale)
          .position(x: proxy.size.width / 2, y: proxy.size.height / 2)
      }
      .clipped()
      .contentShape(.rect)
    } else {  // 모델
      // 작가는 자르기 전 영상 전체를 보내므로, 작가 화면과 같은 크기로 키우고 잘라야 같은 범위가 보인다.
      // 키운 영상이 프리뷰 영역(과 그 위 가이드 영역)을 넓히지 않도록 영역 크기의 바탕 위에 겹친다.
      Color.clear
        .overlay {
          modelPreviewPlayer
            .frame(width: modelBaseFeedSize.width, height: modelBaseFeedSize.height)
            .scaleEffect(modelBaseFeedSize.width > 0 ? modelFeedSize.width / modelBaseFeedSize.width : 1)
        }
        .clipped()
    }
  }

  @ViewBuilder
  private var modelPreviewPlayer: some View {
    #if DEBUG
    DebugPreviewPlayerView(previewModel: previewModel)
    #else
    PreviewPlayerView(previewModel: previewModel)
    #endif
  }

  /// 작가 화면처럼 영상 뷰는 4:3 크기로 두고 16:9 확대는 배율로 보인다.
  private var modelBaseFeedSize: CGSize {
    PhotoAspectRatioGeometry.cameraFeedSize(previewWidth: cameraViewModel.previewWidth, ratio: .ratio4x3)
  }

  private var modelFeedSize: CGSize {
    PhotoAspectRatioGeometry.cameraFeedSize(
      previewWidth: cameraViewModel.previewWidth,
      ratio: cameraViewModel.photoAspectRatio
    )
  }

  var magnificationGesture: some Gesture {
    MagnifyGesture()
      // 핀치를 하는 동안 계속 호출
      .onChanged { value in
        isZooming = true  // 줌 시작

        // 이전 값 대비 상대적 변화량
        let delta = value.magnification / previousMagnificationValue
        // 다음 계산을 위해 현재 배율을 이전 값으로 저장
        previousMagnificationValue = value.magnification

        // 전체 줌 배율 업데이트
        let newZoom = currentZoomFactor * delta
        let clampedZoom = max(0.5, min(newZoom, 2.0))
        currentZoomFactor = clampedZoom

        cameraViewModel.setZoom(factor: currentZoomFactor, ramp: false)
      }
      // 핀치를 마쳤을때 한 번 호출될 로직
      .onEnded { _ in
        isZooming = false

        cameraViewModel.setZoom(factor: currentZoomFactor, ramp: true)
        previousMagnificationValue = 1.0
      }

  }
}
