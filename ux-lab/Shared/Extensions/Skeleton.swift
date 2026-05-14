import SwiftUI

struct SkeletonView<Content: View>: View {
  let isLoading: Bool
  let content: Content

  init(
    isLoading: Bool,
    @ViewBuilder content: () -> Content
  ) {
    self.isLoading = isLoading
    self.content = content()
  }

  var body: some View {
    content
      .redacted(reason: isLoading ? .placeholder : [])
      .overlay {
        if isLoading {
          ShimmerBand()
            .mask(content.redacted(reason: .placeholder))
        }
      }
  }
}

extension View {
  func skeleton(isLoading: Bool) -> some View {
    SkeletonView(isLoading: isLoading) {
      self
    }
  }
}

struct ShimmerBand: View {
  @State private var phase: CGFloat = -1

  var body: some View {
    GeometryReader { geo in
      let width = geo.size.width * 0.6

      LinearGradient(
        stops: [
          .init(color: .clear, location: 0),
          .init(color: Color.white.opacity(0.35), location: 0.5),
          .init(color: .clear, location: 1)
        ],
        startPoint: .leading,
        endPoint: .trailing
      )
      .frame(width: width)
      .offset(x: (geo.size.width + width) * phase)
      .onAppear {
        phase = -1
        withAnimation(.linear(duration: 1.2).repeatForever(autoreverses: false)) {
          phase = 1
        }
      }
    }
    .allowsHitTesting(false)
  }
}
