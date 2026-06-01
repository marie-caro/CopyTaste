import SwiftUI

extension ErrorCaseStudyDetailView {
  @ViewBuilder
  func someErrorView(hasError: Binding<Bool>, showInlineError: Bool, showPopup: Bool) -> some View {
    VStack(alignment: .leading) {
      Text("Settings")
        .font(.title)
        .padding(.vertical, 10)
      Text("This page allows you to change your personal information. For any more action please send us an email at support@contact.com.")
        .font(.caption)
        .padding(10)

      Divider()

      settingField(label: "Username", value: $userName)
      settingField(label: "Age", value: $userAge)
      settingField(label: "Email", value: $wrongInput, hasError: hasError.wrappedValue, showInlineError: showInlineError)

      Button(action: {
        hasError.wrappedValue = true
      }) {
        Text("Save")
          .frame(maxWidth: .infinity)
          .frame(height: 45)
          .background(RoundedRectangle(cornerRadius: 12).fill(Color(red: 36/255, green: 33/255, blue: 36/255)))
          .foregroundColor(.white)
          .shadow(radius: 5, y: 4)
      }
      .padding(.top, 100)
    }
    .overlay(alignment: .center) {
      if hasError.wrappedValue && showPopup {
        ZStack {
          VStack(spacing: 16) {
            Image(systemName: "exclamationmark.triangle.fill")
              .font(.system(size: 40))
              .foregroundColor(.red)
            Text("Invalid Email")
              .font(.title2)
              .fontWeight(.bold)
            Text("A valid email must be provided.\nIt must follow the structure: example@example.com")
              .font(.body)
              .multilineTextAlignment(.center)
              .foregroundColor(.secondary)
            Button("Got it") {
              hasError.wrappedValue = false
            }
            .frame(maxWidth: .infinity)
            .frame(height: 45)
          }
          .padding(32)
          .frame(width: 320)
          .background(Color(.systemBackground))
          .cornerRadius(20)
          .shadow(radius: 20, y: 8)
        }
      }
    }    .padding(.horizontal, 15)
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  @ViewBuilder
  private func settingField(label: String, value: Binding<String>, hasError: Bool = false, showInlineError: Bool = false) -> some View {
    Text(label)
      .font(.headline)
    TextField(label, text: value)
      .padding(10)
      .frame(height: 45)
      .background(RoundedRectangle(cornerRadius: 12).fill(Color(red: 245/255, green: 245/255, blue: 245/255)))
      .overlay(
        RoundedRectangle(cornerRadius: 12)
          .stroke(hasError ? Color.red : Color.clear, lineWidth: 1)
      )
    VStack(alignment: .leading, spacing: 0) {
      Text("A valid email must be provided to update your information.")
      Text("It must follow the following structure: example@example.com.")
    }
    .foregroundColor(Color.red)
    .font(.caption)
    .opacity(hasError && showInlineError ? 1 : 0)
  }
}
