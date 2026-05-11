import SwiftUI

@Observable
class CaseStudyDetailViewModel {
  var caseStudy: CaseStudyModel
  var selectedVariant: VariantModel? = nil
  
  init(
    _ caseStudy: CaseStudyModel,
    _ selectedVariant: VariantModel? = nil
  ) {
    self.caseStudy = caseStudy
    self.selectedVariant = selectedVariant
  }
}

struct CaseStudyModel: Identifiable {
  var id = UUID()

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
