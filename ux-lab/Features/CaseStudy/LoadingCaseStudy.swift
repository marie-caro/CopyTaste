import RiveRuntime
import SwiftUI

struct LoadingCaseStudyDetailView: View {
  @Bindable var viewModel: CaseStudyDetailViewModel

  let toolbarTitles = ["Overview", "Variants"]
  let variantToolbarTitles = ["Spinner", "Skeleton", "Progressive", "Animation"]
  let cards: [Card] = [
    Card(label: "Pizza & Calzone", description: "Carottes Cuites dans la casserole, 30 minutes plus tard dand l'assiette"),
    Card(label: "Pizza & Calzone", description: "Carottes Cuites dans la casserole, 30 minutes plus tard dand l'assiette"),
    Card(label: "Pizza & Calzone", description: "Carottes Cuites dans la casserole, 30 minutes plus tard dand l'assiette")
  ]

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
        spinnerView
      } else  if viewModel.selectedVariant == 1 {
        skeletonView
      } else if viewModel.selectedVariant == 2 {
        progressiveView
          .onAppear {viewModel.visibleCards.removeAll()}
      } else {
        animationView()
      }
    }
  }
  
  private var spinnerView : some View {
    VStack(alignment: .center, spacing: Spacing.lg) {
      Spacer()
      Spinner()
      Text("Loading Pizza Menu")
      Spacer()
    }
  }

  private var skeletonView : some View {
    VStack {
      ForEach(cards) { card in
        card
          .skeleton(isLoading: true)
      }
    }
  }

  struct animationView: View {
    @StateObject private var rive = RiveViewModel(fileName: "loadingAnimation")
    
    var body: some View {
      VStack {
        rive.view()
      }
    }
  }

  @ViewBuilder
  private var progressiveView: some View {
    VStack(spacing: Spacing.md) {
      ForEach(Array(cards.enumerated()), id: \.element.id) { index, card in
        card
          .opacity(viewModel.visibleCards.contains(card.id) ? 1 : 0)
          .animation(.easeInOut(duration: 0.4), value: viewModel.visibleCards)
          .task {
            guard !viewModel.visibleCards.contains(card.id) else { return }
            try? await Task.sleep(for: .seconds(Double(index) * 2))
            viewModel.visibleCards.insert(card.id)
          }
      }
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
