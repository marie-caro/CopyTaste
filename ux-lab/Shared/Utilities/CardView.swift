import SwiftUI

struct Card: View, Identifiable {
  let id: UUID
  let label: String?
  let description: String?
  let caption: String?

  init(
    id: UUID = UUID(),
    label: String? = nil,
    description: String? = nil,
    caption: String? = nil
  ) {
    self.id = id
    self.label = label
    self.description = description
    self.caption = caption
  }

  private var hasLabel: Bool { !(label?.isEmpty ?? true) }
  private var hasDescription: Bool { !(description?.isEmpty ?? true) }
  private var hasCaption: Bool { !(caption?.isEmpty ?? true) }

  var body: some View {
    HStack(alignment: .top, spacing: 12) {
      Circle()
        .fill(Color(.systemGray5))
        .frame(width: 56, height: 56)
        .overlay {
          Image(systemName: "fork.knife")
            .font(.system(size: 20, weight: .semibold))
            .foregroundStyle(.secondary)
        }

      VStack(alignment: .leading, spacing: 4) {
        if hasLabel {
          Text(label!)
            .font(.headline)
            .fontWeight(.semibold)
            .foregroundStyle(.primary)
            .lineLimit(2)
        }

        if hasDescription {
          Text(description!)
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.leading)
            .fixedSize(horizontal: false, vertical: true)
        }

        if hasCaption {
          Text(caption!)
            .font(.caption)
            .foregroundStyle(.tertiary)
            .lineLimit(2)
        }
      }
      .frame(maxWidth: .infinity, alignment: .leading)
    }
    .padding(16)
    .frame(maxWidth: .infinity, alignment: .leading)
    .background(
      RoundedRectangle(cornerRadius: 16, style: .continuous)
        .fill(Color(.secondarySystemBackground))
    )
    .overlay(
      RoundedRectangle(cornerRadius: 16, style: .continuous)
        .stroke(Color(.separator).opacity(0.15), lineWidth: 1)
    )
    .padding(.horizontal, Spacing.md)
  }
}

#Preview {
  VStack(spacing: 16) {
    Card(
      label: "Pizza & Calzone",
      description: "Carottes cuites dans la casserole, 30 minutes plus tard dans l'assiette.",
      caption: "Ready in 30 min"
    )

    Card(
      label: "Risotto",
      description: "Creamy rice with mushrooms and parmesan."
    )
  }
  .padding()
}
