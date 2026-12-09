import SwiftUI

extension CameraView {
  struct FocusView {
    @Binding var position: CGPoint
    /// 이 뷰를 감싼 프리뷰의 확대 배율. 표시 크기가 비율마다 달라지지 않게 되돌린다.
    let previewScale: CGFloat
  }
}

extension CameraView.FocusView: View {
  var body: some View {
    Rectangle()
      .frame(width: 70, height: 70)
      .foregroundStyle(.clear)
      .border(Color.yellow, width: 1.5)
      .scaleEffect(1 / previewScale)
      .position(x: position.x, y: position.y)
  }
}
