import RiveRuntime
import SwiftUI

struct CaseStudyDetailView: View {
  @State var viewModel: CaseStudyDetailViewModel
  @State private var selectedView = 0
  @State private var selectedVariant = 0

  @State private var isSkeletonLoading: Bool = true
  @State private var visibleCards: Set<UUID> = []

  let toolbarTitles = ["Overview", "Variants"]
  let variantToolbarTitles = ["Spinner", "Skeleton", "Animation", "Progressive", "Line"]
  let cards: [Card] = [
    Card(label: "Pizza & Calzone", description: "Carottes Cuites dans la casserole, 30 minutes plus tard dand l'assiette"),
    Card(label: "Pizza & Calzone", description: "Carottes Cuites dans la casserole, 30 minutes plus tard dand l'assiette"),
    Card(label: "Pizza & Calzone", description: "Carottes Cuites dans la casserole, 30 minutes plus tard dand l'assiette")
  ]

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
      } else if selectedVariant == 2 {
        animationView()
      } else if selectedVariant == 3 {
        progressiveView
          .onAppear {visibleCards.removeAll()}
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
      ForEach(cards) { card in
        card
          .skeleton(isLoading: isSkeletonLoading)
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
          .opacity(visibleCards.contains(card.id) ? 1 : 0)
          .animation(.easeInOut(duration: 0.4), value: visibleCards)
          .task {
            guard !visibleCards.contains(card.id) else { return }
            try? await Task.sleep(for: .seconds(Double(index) * 2))
            visibleCards.insert(card.id)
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
