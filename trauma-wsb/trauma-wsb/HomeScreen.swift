import SwiftUI
import SwiftData

struct HomeScreen: View {
    @State private var isSurveyPresented: Bool = false
    @State private var viewModel: ViewModel

    init(viewModel: ViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                HStack(spacing: 0) {
                    Image(.appLogo)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)

                    Text("app_name")
                        .font(.title)
                        .bold()
                    Spacer()
                }
                Spacer()
                if viewModel.canDisplayConsistencyBadge {
                    Shield()
                }
                Spacer()
                Text("home_screen_welcome_label")
                    .font(.system(size: 16))
                    .foregroundColor(Color.text)
                    .multilineTextAlignment(.center)
                Spacer()
                buttonsSection
                Spacer()
            }
            .padding(32)
            .appliedBackgroundColor()
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    NavigationLink(destination: MoreScreen()) {
                        Image(systemName: "ellipsis.circle")
                    }
                }
            }
            .fullScreenCover(isPresented: $isSurveyPresented, onDismiss: viewModel.performCleanUpAndRefresh) {
                SurveyView(viewModel: viewModel.surveyModel)
            }
        }
        .navigationBarBackButtonHidden(true)
    }

    private var buttonsSection: some View {
        VStack(spacing: 16) {
            if let disclaimer =  viewModel.disclaimerConfiguration {
                Text(disclaimer.localized())
                    .font(.caption)
                    .padding(0)
            }
            Button("home_screen_navigate_to_survey_button") {
                viewModel.navigateToSurveyScreen(isContiniuation: false)
                isSurveyPresented = true
            }
            .buttonStyle(PrimaryButtonStyle())
            .disabled(viewModel.surveyLimitExceeded)

            if viewModel.canPresentContiniueButton {
                Button("home_screen_continue_survey_button") {
                    viewModel.navigateToSurveyScreen(isContiniuation: true)
                    isSurveyPresented = true
                }
                .buttonStyle(PrimaryButtonStyle())
            }

            if let result = viewModel.surveyResults {
                NavigationLink("home_screen_recent_survey_button") {
                    SurveyResultsView(survey: result)
                }
                .buttonStyle(PrimaryButtonStyle())
            }
        }
    }
}


struct HomeScreen_Previews: PreviewProvider {
    static var previews: some View {
        HomeScreen(viewModel: .init(persistenceCoordinator: DefaultPersistenceCoordinator(context: MockDataContainer.mockModelContext())))
    }
}
