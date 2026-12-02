import SwiftUI

enum PenToolType {
  case undo
  case eraser
}

struct PenToolButton {
  let penToolType: PenToolType
  let isActive: Bool
  var axis: Axis = .horizontal
  var hitInsets = EdgeInsets()
  let tapAction: () -> Void
}

extension PenToolButton {
  private var iconName: String {
    switch penToolType {
    case .undo:
      return "arrow.uturn.backward"
    case .eraser:
      return "trash"
    }
  }
}

extension PenToolButton: View {
  var body: some View {
    Button(action: tapAction) {
      Image(systemName: iconName)
        .font(.system(size: axis == .vertical ? 17 : 18, weight: axis == .vertical ? .regular : .light))
        .frame(width: axis == .vertical ? 24 : nil, height: axis == .vertical ? 20 : 39)
        .foregroundStyle(isActive ? .offWhite : .gray600)
        .padding(hitInsets)
        .contentShape(.rect)
    }
    .disabled(!isActive)
  }
}

#Preview {
  HStack(spacing: 16) {
    PenToolButton(penToolType: .undo, isActive: false) {}

    PenToolButton(penToolType: .undo, isActive: true) {}

    PenToolButton(penToolType: .eraser, isActive: true) {}

    PenToolButton(penToolType: .eraser, isActive: false) {}

  }
  .padding()
  .background(.gray.opacity(0.3))
}
