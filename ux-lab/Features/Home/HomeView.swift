import SwiftUI

struct HomeView: View {
  @State var viewModel = HomeViewModel()

  var body: some View {
    VStack {
      Text("Our study cases")
        .font(.title)
      ForEach(viewModel.caseStudies) { caseStudy in
        NavigationLink {
          switch caseStudy.type {
          case .loading: LoadingCaseStudyDetailView(viewModel: CaseStudyDetailViewModel(caseStudy))
          case .error:   ErrorCaseStudyDetailView(viewModel: CaseStudyDetailViewModel(caseStudy))
          }
        } label: {
          Text(caseStudy.title)
            .font(.caption)
        }
      }
    }
  }
}

@Observable
class HomeViewModel {
  var caseStudies: [CaseStudyModel] = [
    loadingStatesCaseStudy,
    errorHandlingCaseStudy
  ]
}
