
import SwiftUI

let loadingStatesCaseStudy = CaseStudyModel(
  type: .loading,
  title: "Loading States",
  description: "Exploring how different loading strategies affect perceived performance and user trust.",
  problem: "Users abandon apps when loading feedback is unclear or feels slow, even if performance is acceptable.",
  choiceFocus: "How should we communicate loading progress to users?",
  variants: [
    VariantModel(
      title: "Spinner (Indeterminate Loading)",
      description: "A simple activity indicator that shows something is happening, but gives no progress feedback.",
      advantages: [
        "Simple to implement",
        "Low cognitive load",
        "Works for unknown duration tasks"
      ],
      disadvantages: [
        "Feels slower over time",
        "No sense of progress",
        "Can increase perceived wait time"
      ]
    ),
    VariantModel(
      title: "Skeleton Loading",
      description: "Shows a placeholder UI structure while content is loading.",
      advantages: [
        "Reduces perceived wait time",
        "Gives structure and context",
        "Feels more responsive"
      ],
      disadvantages: [
        "Harder to implement consistently",
        "Can be misleading if layout changes",
        "Extra design effort required"
      ]
    ),
    VariantModel(
      title: "Progressive Content Loading",
      description: "Content loads incrementally, with visible partial updates.",
      advantages: [
        "Feels fast and dynamic",
        "Users see real data quickly",
        "Improves engagement"
      ],
      disadvantages: [
        "More complex state management",
        "UI can feel unstable if not designed well",
        "Requires careful ordering of data"
      ]
    )
  ]
)

let errorHandlingCaseStudy = CaseStudyModel(
  type: .error,
  title: "Error Handling Patterns",
  description: "How different error representations affect user trust and recovery behavior.",
  problem: "Poor error messaging leads to confusion, frustration, and app abandonment.",
  choiceFocus: "How should we communicate errors in a way that helps users recover?",
  variants: [
    VariantModel(
      title: "Network Failure",
      description: "No internet connection or timeout during request.",
      advantages: [
        "Clear user communication",
        "Can suggest retry or offline mode",
        "Easy to classify and handle"
      ],
      disadvantages: [
        "Common and repetitive",
        "Can feel generic if not designed well",
        "Often treated as binary (on/off network)"
      ]
    ),
    VariantModel(
      title: "Server Error (5xx)",
      description: "Backend failure or service outage.",
      advantages: [
        "Transparent system feedback",
        "Helps set expectations",
        "Can guide users to retry later"
      ],
      disadvantages: [
        "User cannot fix issue",
        "Can feel frustrating",
        "Needs careful tone to avoid blame"
      ]
    ),
    VariantModel(
      title: "Parsing / Data Error",
      description: "Data received but cannot be decoded or displayed properly.",
      advantages: [
        "Helps detect hidden bugs",
        "Improves system robustness",
        "Useful for debugging and logging"
      ],
      disadvantages: [
        "Confusing for end users",
        "Hard to explain in UX terms",
        "Often hidden instead of surfaced properly"
      ]
    )
  ]
)
