import SwiftUI

struct CameraSettingButton {
  let title: LocalizedStringKey
  var systemName = ""
  /// SF Symbol 대신 에셋 이미지를 쓰는 버튼
  var imageResource: ImageResource?
  let isActive: Bool
  let tapAction: () -> Void
  let isToolBar: Bool
}

extension CameraSettingButton: View {
  var body: some View {
    if isToolBar {
      Button(action: { tapAction() }) {
        VStack {
          Image(systemName: systemName)
            .typo(.sfR13)

          Text(title)
            .typo(.sfM12)
        }
        .tint(isActive ? Color.MiscellaneousWindowControlsMinimize : .black)
      }
    } else {
      VStack(alignment: .center, spacing: 9) {
        Button(action: { tapAction() }) {
          Circle()
            .fill(.black.opacity(0.5))
            .frame(width: 66, height: 66)
            .overlay {
              Group {
                if let imageResource {
                  Image(imageResource)
                    .renderingMode(.template)
                    .resizable()
                    .frame(width: 26, height: 26)
                    .accessibilityLabel(title)
                } else {
                  Image(systemName: systemName)
                    .font(.system(size: 28))
                }
              }
              .foregroundStyle(isActive ? .photographerPrimary : .offWhite)
            }
        }

        Text(title)
          .typo(.sfRoundedR15)
          .foregroundStyle(.offWhite)
          .multilineTextAlignment(.center)
      }
    }

  }
}

#Preview {
  VStack(spacing: 30) {

    HStack {
      CameraSettingButton(title: "LIVE", systemName: "livephoto.slash", isActive: false, tapAction: {}, isToolBar: false)

      CameraSettingButton(title: "LIVE", systemName: "livephoto", isActive: true, tapAction: {}, isToolBar: false)

      CameraSettingButton(title: "LIVE", systemName: "livephoto.badge.automatic", isActive: true, tapAction: {}, isToolBar: false)
    }

    HStack {

      CameraSettingButton(title: "플래시", systemName: "bolt.slash", isActive: false, tapAction: {}, isToolBar: false)

      CameraSettingButton(title: "플래시", systemName: "bolt.fill", isActive: true, tapAction: {}, isToolBar: false)

      CameraSettingButton(title: "플래시", systemName: "bolt.badge.automatic.fill", isActive: true, tapAction: {}, isToolBar: false)
    }

    HStack {

      CameraSettingButton(title: "그리드", systemName: "grid", isActive: false, tapAction: {}, isToolBar: false)

      CameraSettingButton(title: "그리드", systemName: "grid", isActive: true, tapAction: {}, isToolBar: false)
    }

    Text("test")
      .contextMenu {
        ControlGroup {
          CameraSettingButton(
            title: "플래시",
            systemName: "bolt.fill",
            isActive: true,
            tapAction: {},
            isToolBar: true
          )
          .tint(.photographerPrimary)

          CameraSettingButton(
            title: "LIVE",
            systemName: "livephoto",
            isActive: true,
            tapAction: {},
            isToolBar: true
          )
          .tint(.black)
        }
      }
  }

  .frame(maxWidth: .infinity, maxHeight: .infinity)
  .background(.gray)
}
