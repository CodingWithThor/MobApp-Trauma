//
//  SurveyProgressView.swift
//  trauma
//
//  Created by Marcin Klisz on 01/06/2025.
//

import SwiftUI

struct SurveyProgressView: View {
    struct Configuration {
        let questionsCount: Int
        let totalQuestionCount: Int
        let sectionIndex: Int
        let answersVariant: [String]
        let finalQuestionIndex: Int?
        let answersCount: Int
    }

    @Binding var currentQuestionIndex: Int
    @State private var presentAnswerDescription: Bool = false

    let configuration: Configuration
    private var sectionIndexFormatted: String {
        String(configuration.sectionIndex+1)
    }

    var body: some View {
        VStack(alignment: .center) {
            ProgressView(value: Double(currentQuestionIndex+1), total: Double(configuration.totalQuestionCount))
            ZStack {
                progressLabel
                HStack {
                    Spacer()
                    Button {
                        presentAnswerDescription = true
                    } label: {
                        Image(systemName: "info.circle")
                    }
                }
            }
        }
        .sheet(isPresented: $presentAnswerDescription) {
            AnswerConfigurationDialog(configuration: .init(sectionIndex: configuration.sectionIndex,
                                                           answerCount: configuration.answersCount,
                                                           answerVariants: configuration.answersVariant))
                    .presentationDetents([.fraction(0.4)])
                    .appliedBackgroundColor()
        }
    }

    private var progressLabel: some View {
        switch configuration.questionsCount {
        case 2...3:
            Text(String(format: "survey_triple_questions_view_progress_label_format".localized(),
                        sectionIndexFormatted,
                        String(currentQuestionIndex + 1),
                        String(configuration.finalQuestionIndex! + 1),
                        configuration.totalQuestionCount.description))
        case 4...:
                Text(String(format: "survey_all_questions_view_progress_label_format".localized(), sectionIndexFormatted))
        default:
            Text(String(format: "survey_single_question_view_progress_label_format".localized(),
                        sectionIndexFormatted,
                        String(currentQuestionIndex + 1),
                        configuration.totalQuestionCount.description))
        }
    }
}

#Preview {
    @Previewable @State var progress: Int = 1
    SurveyProgressView(currentQuestionIndex: $progress, configuration: .init(questionsCount: 3,
                                                                             totalQuestionCount: 2,
                                                                             sectionIndex: 2,
                                                                             answersVariant: ["Fixture", "Fixture", "Fixture", "Fixture"],
                                                                             finalQuestionIndex: 3,
                                                                             answersCount: 4))
        .padding()
    Button("Add") {
        progress += 1
    }
}
