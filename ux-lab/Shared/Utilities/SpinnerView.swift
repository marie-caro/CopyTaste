import SwiftUI

struct Spinner: View {
  var body: some View {
    ProgressView()
      .progressViewStyle(CircularProgressViewStyle(tint: .gray))
      .scaleEffect(2.0, anchor: .center)
      .onAppear {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
        }
      }
  }
}

