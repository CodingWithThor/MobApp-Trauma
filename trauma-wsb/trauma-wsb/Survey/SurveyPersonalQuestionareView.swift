//
//  SurveyPersonalQuestionareView.swift
//  trauma
//
//  Created by Marcin Klisz on 18/03/2025.
//

import SwiftData
import SwiftUI

struct SurveyPersonalQuestionareView: View {
    struct Configuration: Identifiable, Hashable, Equatable {
        let id: UUID = UUID()
        let genderOptions: [String]
        let professionOptions: [String]
        let stateOptions: [String]
    }

    let configuration: Configuration
    let dismissAction: DismissAction
    @Environment(SurveyViewModel.self) private var viewModel
    @State private var genderSelection: Int = 4
    @State private var professionSelection: String = ""
    @State private var stateSelection: String = ""
    @Environment(\.colorScheme) var colorScheme

    private var isFormValid: Bool {
        professionSelection != "" && stateSelection != ""
    }

    var body: some View {
        VStack(spacing: 0) {
            Form {
                if !configuration.genderOptions.isEmpty {
                    Picker(
                        "questionare_personal_section_gender_question".localized(),
                        selection: $genderSelection
                    ) {
                        ForEach(
                            Array(
                                zip(
                                    configuration.genderOptions.indices,
                                    configuration.genderOptions)), id: \.0
                        ) { index, item in
                            Text(item.localized()).tag(index)
                        }
                    }
                    .pickerStyle(.menu)
                    .listRowBackground(
                        stateSelection.isEmpty
                        ? Color.picker
                        : Color.personalQuestionare
                    )
                }

                Section {
                    Picker(
                        "questionare_personal_section_proffesion_question".localized(),
                        selection: $professionSelection) {
                        ForEach(configuration.professionOptions, id: \.self) { item in
                            Text(item.localized()).tag(item)
                        }
                    }
                    .pickerStyle(.menu)
                }
                .foregroundStyle(professionSelection.isEmpty ? Color.text : Color.border)
                .listRowBackground(
                    professionSelection.isEmpty
                    ? Color.picker
                    : Color.personalQuestionare
                )

                Section {
                    Picker(
                        "questionare_personal_section_location_question".localized(),
                        selection: $stateSelection) {
                        ForEach(configuration.stateOptions, id: \.self) { item in
                            Text(item.localized()).tag(item)
                        }
                    }
                    .pickerStyle(.menu)
                }
                .foregroundStyle(professionSelection.isEmpty ? Color.text : Color.border)
                .listRowBackground(
                    stateSelection.isEmpty
                    ? Color.picker
                    : Color.personalQuestionare
                )
            }
            .scrollContentBackground(.hidden)
            .frame(height: 300)

                IconButton(systemName: "arrow.right") {
                    viewModel.savePersonalInfo(gender: genderSelection, profession: professionSelection, voivodeship: stateSelection)
                    viewModel.navigateTo(.nextSectionDescription)
                }
                .disabled(!isFormValid)

        }
        .appliedBackgroundColor()
        .customNavigation(dismissAction: dismissAction,
                          withAlert: false)
    }
}

#Preview {
    @Previewable @State var model = SurveyViewModel(
        persitenceCoordinator: MockPersistenceCoordinator())
    NavigationView {
        SurveyPersonalQuestionareView(
            configuration: .init(
                genderOptions: [],
                professionOptions: ["1", "2"],
                stateOptions: ["1", "2"]),
            dismissAction: EnvironmentValues().dismiss
        )
        .environment(model)
    }
}
