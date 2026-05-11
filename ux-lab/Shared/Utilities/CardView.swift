import SwiftUI

struct Card: View {
  var label: String?
  var description: String?
  var caption: String?

  init(
    _ label: String? = nil,
    _ description: String? = nil,
    _ caption: String? = nil
  ) {
    self.label = label
    self.description = description
    self.caption = caption
  }

  var body: some View {
    HStack() {
      Circle()
        .fill(Color(.systemGray6))
        .frame(height: 65)
      VStack {
        if let label, !label.isEmpty {
          Text(label)
            .font(.headline.bold())
        }
        if let description, !description.isEmpty {
          Text(description)
        }
        if let caption, !caption.isEmpty {
          Text(caption)
        }
      }
    }
    .font(.body)
    .padding(Spacing.md)
    .foregroundColor(Color(.white))
    .frame(maxWidth: .infinity, alignment: .leading)
    .background {
      RoundedRectangle(cornerRadius: 10)
        .foregroundColor(.gray.opacity(0.3))
    }
    .padding(.horizontal, Spacing.md)
  }
}

#Preview {
  Card("Pizza & Calzone", "Carottes Cuites dans la casserole, 30 minutes plus tard dand l'assiette")
    .skeleton(RoundedRectangle(cornerRadius: 10), isLoading: true)
}
