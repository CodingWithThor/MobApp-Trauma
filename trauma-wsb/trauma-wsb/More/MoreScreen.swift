import SwiftUI

struct MoreScreen: View {
    @AppStorage("isDarkModeEnabled") private var darkModeEnabled: Bool = false
    var body: some View {
        VStack {
            ZStack {
                Form {
                    Section("more_screen_section_settings_label") {
                        Toggle("more_screen_dark_mode_toggle_label", isOn: $darkModeEnabled)
                        Button("more_screen_change_language_button_label") {
                            if let settingsURL = URL(string: UIApplication.openSettingsURLString) {
                                UIApplication.shared.open(settingsURL)
                            }
                        }
                    }

                    Section("more_screen_section_about_project_label") {
                        NavigationLink("more_screen_terms_agreement_textlink_label") {
                            UserTermsAgreementView()
                        }

                        NavigationLink("more_screen_certification_textlink_label") {
                            Text("certification_info_main_text")
                                .padding(24)
                                .multilineTextAlignment(.center)
                                .appliedBackgroundColor()
                                .navigationBarWithLogo()
                        }

                        NavigationLink("more_screen_about_project_textlink_label") {
                            AboutProjectView()
                        }
                    }

                    Section("more_screen_section_more_label") {
                        Button("more_menu_rate_app_button") {
                            if let appStoreURL = URL(string: "itms-apps://itunes.apple.com/app/idYOUR_APP_ID?action=write-review") {
                                UIApplication.shared.open(appStoreURL)
                            }
                        }
                    }
                }
                VStack {
                    Spacer()
                    Text("more_screen_footer")
                        .font(.footnote)
                        .foregroundColor(.gray)
                        .padding(.bottom)
                }
            }
        }
        .scrollContentBackground(darkModeEnabled ? .hidden : .visible)
        .navigationBarWithLogo()
        .appliedBackgroundColor()
    }
}

#Preview {
    NavigationStack {
        MoreScreen()
    }
}
