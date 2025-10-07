import SwiftUI
import SwiftData

@main
struct TraumaWSBApp: App {
    @AppStorage("UserEULAConsent") private var userEULAConsent: Bool = false
    @AppStorage("isDarkModeEnabled") private var isDarkModeEnabled: Bool = false
    let modelContainer: ModelContainer
    let persistenceCoordinator: PersistenceCoordinator

    init() {
        do {
            modelContainer = try ModelContainer(for: Survey.self, PersonalInfo.self, SurveySection.self, Question.self, QuestionCategoryScore.self)
        } catch {
            fatalError("Failed to initialize contaier: error \(error.localizedDescription)")
        }

        self.persistenceCoordinator = DefaultPersistenceCoordinator(context: modelContainer.mainContext)
    }

    var body: some Scene {
        WindowGroup {
            if userEULAConsent {
                HomeScreen(viewModel: .init(persistenceCoordinator: persistenceCoordinator))
                    .preferredColorScheme(isDarkModeEnabled ? .dark : .light)
            } else {
                UserTermsAgreementView()
            }
        }
    }
}
