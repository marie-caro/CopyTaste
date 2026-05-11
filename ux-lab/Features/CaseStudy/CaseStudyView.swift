import SwiftUI

struct CaseStudyDetailView: View {
  @State var viewModel: CaseStudyDetailViewModel
  @State private var selectedView = 0
  @State private var selectedVariant = 0
  @State private var isSkeletonLoading: Bool = true
  let toolbarTitles = ["Overview", "Variants"]
  let variantToolbarTitles = ["Spinner", "Skeleton", "Progressive"]

  var body: some View {
    VStack() {
      SegmentedToolbar(titles: toolbarTitles, selectedIndex: $selectedView)
        .padding(.top, Spacing.xs)
      if selectedView == 0 {
        overviewContent
      } else {
        variantsContent
      }
      Spacer()
    }
    //.frame(maxWidth: .infinity)
  }

  private var overviewContent: some View {
    VStack(alignment: .leading , spacing: Spacing.md) {
      Text(viewModel.caseStudy.title)
        .font(.title).fontWeight(.bold)

      Text(viewModel.caseStudy.description)
      Text(viewModel.caseStudy.problem)
      Text(viewModel.caseStudy.choiceFocus)
      
      ForEach(viewModel.caseStudy.variants) { variant in
          variantView(variant: variant)
      }
    }
    .padding(.top, Spacing.lg)
    .font(.caption)
  }

  @ViewBuilder
  private var variantsContent: some View {
    VStack {
      SegmentedToolbar(titles: variantToolbarTitles, selectedIndex: $selectedVariant, size: .xs)
        .padding(.bottom, Spacing.lg)
      if selectedVariant == 0 {
        spinnerView
      } else  if selectedVariant == 1 {
        skeletonView
      } else {
      progressiveView
      }
    }
  }
  
  private var spinnerView : some View {
    VStack(alignment: .center, spacing: Spacing.md) {
      Spacer()
      Spinner()
      Text("Loading contacts")
      Spacer()
    }
  }

  private var skeletonView : some View {
    VStack {
      Toggle("Loading", isOn: $isSkeletonLoading)
      Card("Pizza & Calzone", "Carottes Cuites dans la casserole, 30 minutes plus tard dand l'assiette")
        .skeleton(RoundedRectangle(cornerRadius: 10), isLoading: isSkeletonLoading)
      Card("Pizza & Calzone", "Carottes Cuites dans la casserole, 30 minutes plus tard dand l'assiette")
        .skeleton(RoundedRectangle(cornerRadius: 10), isLoading: isSkeletonLoading)
      Card("Pizza & Calzone", "Carottes Cuites dans la casserole, 30 minutes plus tard dand l'assiette")
        .skeleton(RoundedRectangle(cornerRadius: 10), isLoading: isSkeletonLoading)
      Card("Pizza & Calzone", "Carottes Cuites dans la casserole, 30 minutes plus tard dand l'assiette")
        .skeleton(RoundedRectangle(cornerRadius: 10), isLoading: isSkeletonLoading)
    }
  }
  
  private var progressiveView : some View {
    VStack {
      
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
