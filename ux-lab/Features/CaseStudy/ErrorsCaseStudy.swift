import RiveRuntime
import SwiftUI

struct ErrorCaseStudyDetailView: View {
  @Bindable var viewModel: CaseStudyDetailViewModel
  @State var userName = "Meri"
  @State var userAge = "21"
  @State var userMail = "meri@example.com"
  @State var wrongInput = "linkedin.com"

  @State var hasError: Bool = false
  @State var hasPopup: Bool = false

  let toolbarTitles = ["Overview", "Variants"]
  let variantToolbarTitles = ["No Information Given", "Some Error", "Popup"]

  var body: some View {
    VStack() {
      SegmentedToolbar(
          titles: toolbarTitles,
          selectedIndex: $viewModel.selectedView
      )
      if viewModel.selectedView == 0 { overviewContent }
      else { variantsContent }
      Spacer()
    }
  }

  private var overviewContent: some View {
    VStack(alignment: .leading , spacing: Spacing.md) {
      Text(viewModel.caseStudy.title)
        .font(.title).fontWeight(.bold)

      Text(viewModel.caseStudy.description)
      Text(viewModel.caseStudy.problem)
      Text(viewModel.caseStudy.choiceFocus)
      
      ForEach(viewModel.caseStudy.variants, id: \.title) { variant in
          variantView(variant: variant)
      }
    }
    .padding(.top, Spacing.lg)
    .font(.caption)
  }

  @ViewBuilder
  private var variantsContent: some View {
    VStack {
      SegmentedToolbar(titles: variantToolbarTitles, selectedIndex: $viewModel.selectedVariant, size: .xs)
        .padding(.bottom, Spacing.lg)
      if viewModel.selectedVariant == 0 {
        someErrorView(hasError: $hasError, showInlineError: false, showPopup: false)
      } else  if viewModel.selectedVariant == 1 {
        someErrorView(hasError: $hasError, showInlineError: true,  showPopup: false)
      } else if viewModel.selectedVariant == 2 {
        someErrorView(hasError: $hasError, showInlineError: false, showPopup: true)
      } else {
      }
    }
    .onChange(of: viewModel.selectedVariant) {
      hasError = false
    }
  }

  @ViewBuilder
  private func variantView(variant: VariantModel) -> some View {
    VStack(alignment: .leading, spacing: Spacing.xs) {
      Text(variant.title)
        .fontWeight(.semibold)
      Text(variant.description)
    }
    .padding(.bottom, Spacing.md)
  }
}
