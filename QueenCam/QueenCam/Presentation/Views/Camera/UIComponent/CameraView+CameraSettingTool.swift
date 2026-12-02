//
//  CameraView+CameraSettingTool.swift
//  QueenCam
//
//  Created by seungchan on 12/2/26.
//

import SwiftUI

extension CameraView {
  /// 카메라 바구니
  struct CameraSettingTool {
    let cameraViewModel: CameraViewModel
  }
}

extension CameraView.CameraSettingTool {
  private var flashImage: String {
    switch cameraViewModel.isFlashMode {
    case .off:
      return "bolt.slash"
    case .on:
      return "bolt.fill"
    case .auto:
      return "bolt.badge.a"
    @unknown default:
      return "bolt.slash"
    }
  }

  private var liveImage: String {
    cameraViewModel.isLivePhotoOn ? "livephoto" : "livephoto.slash"
  }
}

extension CameraView.CameraSettingTool: View {
  var body: some View {
    HStack(spacing: 21) {
      CameraSettingButton(
        title: "플래시",
        systemName: flashImage,
        isActive: cameraViewModel.isFlashMode != .off,
        tapAction: { cameraViewModel.switchFlashMode() },
        isToolBar: false
      )

      CameraSettingButton(
        title: "LIVE",
        systemName: liveImage,
        isActive: cameraViewModel.isLivePhotoOn,
        tapAction: { cameraViewModel.switchLivePhoto() },
        isToolBar: false
      )

      CameraSettingButton(
        title: "그리드",
        systemName: "grid",
        isActive: cameraViewModel.isShowGrid,
        tapAction: { cameraViewModel.switchGrid() },
        isToolBar: false
      )

      CameraSettingButton(
        title: "비율",
        imageResource: cameraViewModel.photoAspectRatio.imageResource,
        isActive: false,
        tapAction: { cameraViewModel.switchPhotoAspectRatio() },
        isToolBar: false
      )
    }
    .frame(width: 377, height: 189)
    // tint만 쓰면 검은 화면 위에서 너무 어두워져 채움을 따로 둔다.
    .background(Color.hex333333.opacity(0.9), in: .rect(cornerRadius: 59))
    .glassEffect(.regular, in: .rect(cornerRadius: 59))
  }
}
