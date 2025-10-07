//
//  AnswerConfigurationDialog.swift
//  trauma
//
//  Created by Marcin Klisz on 23/05/2025.
//

import SwiftUI

struct AnswerConfigurationDialog: View {
    struct Configuration {
        let sectionIndex: Int
        let answerCount: Int
        let answerVariants: [String]
    }

    let configuration: Configuration

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(String(format: "answers_description_dialog_count_label".localized(), configuration.answerCount.description))
                .padding(.bottom, 12)
            Text("answers_description_dialog_variations_label")
            ForEach(Array(zip(configuration.answerVariants.indices, configuration.answerVariants)), id: \.0) { index, variant in
                Text("\(index) - \(variant.localized())")
            }
            Text("answers_description_dialog_disclaimer".localized())
                .padding(.top, 12)
        }
        .padding()
        .appliedBackgroundColor()
    }
}

#Preview {
    AnswerConfigurationDialog(configuration: .init(sectionIndex: 1, answerCount: 15, answerVariants: ["Jeden", "Dwa", "Trzy"]))
}
