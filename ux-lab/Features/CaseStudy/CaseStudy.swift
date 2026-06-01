import SwiftUI

@Observable
class CaseStudyDetailViewModel {
  var caseStudy: CaseStudyModel

  enum CaseStudyTab {
      case overview
      case variants
  }
  
  var selectedView = 0
  var selectedTab: CaseStudyTab = .overview
  var selectedVariant = 0
  var visibleCards: Set<UUID> = []

  init(_ caseStudy: CaseStudyModel) {
    self.caseStudy = caseStudy
  }
}

enum CaseStudyType {
    case loading
    case error
}

struct CaseStudyModel: Identifiable {
  var id = UUID()

  var type: CaseStudyType
  var title: String
  var description: String
  var problem: String
  var choiceFocus: String
  var variants: [VariantModel]
  }

struct VariantModel: Identifiable {
  var id = UUID()

  var title: String
  var description: String
  var advantages: [String]
  var disadvantages: [String]
}
