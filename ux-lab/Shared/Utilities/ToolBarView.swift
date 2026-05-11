import SwiftUI

struct SegmentedToolbar: View {
  let titles: [String]
  @Binding var selectedIndex: Int
  let size: ToolbarSize?

  // TODO: Change to env or dynamic sizing (e.g., @Environment(\.sizeCategory))
  init(titles: [String], selectedIndex: Binding<Int>, size: ToolbarSize? = .normal) {
    self.titles = titles
    self._selectedIndex = selectedIndex
    self.size = size
  }

  var body: some View {
    ScrollView(.horizontal, showsIndicators: false) {
      HStack(spacing: 8) {
        ForEach(0..<titles.count, id: \.self) { index in
          Button(action: {
            selectedIndex = index
          }) {
            Text(titles[index])
              .padding(.horizontal, size == .xs ? 12 : 16)
              .padding(.vertical, size == .xs ? 6 : 8)
              .background(
                selectedIndex == index ?
                Color.white :
                Color.clear
              )
              .foregroundColor(
                selectedIndex == index ?
                .black :
                .gray.opacity(0.7)
              )
              .cornerRadius(size == .xs ? 16 : 20)
              .overlay(
                RoundedRectangle(cornerRadius: size == .xs ? 16 : 20)
                  .stroke(Color.gray.opacity(0.3), lineWidth: 1)
              )
              .font(size == .xs ? .caption : .body)
          }
          .buttonStyle(PlainButtonStyle())
        }
      }
      .padding(.horizontal, 8)
    }
  }
}

enum ToolbarSize {
  case xs
  case normal
}
