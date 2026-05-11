import SwiftUI

public extension View {
  func skeleton<S>(
    _ shape: S? = nil,
    isLoading: Bool
  ) -> some View where S: Shape {
    guard isLoading else { return AnyView(self) }

    let skeletonShape: AnyShape = if let shape {
      AnyShape(shape)
    } else {
      AnyShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
    }

    return AnyView(
      self
        .opacity(0)
        .overlay(skeletonShape.fill(Color(.systemFill)))
        .overlay(skeletonShape.fill(Color.clear).shimmering())
        .clipShape(skeletonShape)
    )
  }

  func shimmering() -> some View {
    modifier(ShimmeringModifier())
  }
}

public struct ShimmeringModifier: ViewModifier {
  @State private var phase: CGFloat = 0

  public func body(content: Content) -> some View {
    content
      .overlay(
        GeometryReader { geo in
          let bandWidth = geo.size.width * 0.6
          LinearGradient(
            stops: [
              .init(color: .clear, location: 0.0),
              .init(color: Color(.systemBackground).opacity(0.6), location: 0.3),
              .init(color: Color(.systemBackground).opacity(0.8), location: 0.5),
              .init(color: Color(.systemBackground).opacity(0.6), location: 0.7),
              .init(color: .clear, location: 1.0),
            ],
            startPoint: .leading,
            endPoint: .trailing
          )
          .frame(width: bandWidth)
          .offset(x: -bandWidth + (geo.size.width + bandWidth) * phase)
        }
        .clipped()
      )
      .onAppear {
        withAnimation(
          .linear(duration: 1.4)
          .repeatForever(autoreverses: false)
        ) {
          phase = 1
        }
      }
    }
}
