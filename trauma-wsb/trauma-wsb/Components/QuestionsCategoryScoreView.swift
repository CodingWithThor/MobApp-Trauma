//
//  QuestionsCategoryView.swift
//  trauma
//
//  Created by Marcin Klisz on 26/03/2025.
//

import Foundation
import SwiftUI

struct QuestionsCategoryScoreView: View {
    let categoriesScore: [QuestionCategoryScore]
    @State private var showMoreInfo: Bool = false

    var body: some View {
        VStack(alignment: .center, spacing: 6) {
            Grid {
                GridRow {
                    Button {
                        showMoreInfo.toggle()
                    } label: {
                        Image(systemName: "info.circle")
                    }
                    Text("question_category_overall_score_label")
                    Text("question_category_average_score_label")
                }
                .padding(6)
                ForEach(Array(zip(categoriesScore.indices, categoriesScore)), id: \.0) { index, category in
                    GridRow(alignment: .firstTextBaseline) {
                        CategoryDescriptionButton(categoryScore: category, categoryIndex: index)
                        Text(category.score.description)
                        Text(category.avergeScore.formattedString)
                            .foregroundStyle(color(for: category.avergeScore))
                    }
                    .padding(2)
                }
            }
        }
        .sheet(isPresented: $showMoreInfo) {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Spacer()
                        Text("categories_result_description_header")
                            .bold()
                        Spacer()
                    }
                    ForEach(Array(zip(categoriesScore.indices, categoriesScore)), id: \.0) { index, category in
                        let texts = getCategoryTranslations(category.categoryName)
                        if category.categoryName != QuestionCategory.denial {
                            HStack(alignment: .firstTextBaseline) {
                                Text("\(index+1).")
                                VStack(alignment: .leading) {
                                    Text(texts.0 + ",")
                                        .bold()
                                    Text(texts.1)
                                        .multilineTextAlignment(.leading)
                                }
                            }
                        } else {
                            Text("")
                        }
                    }
                }
                .padding()
            }
            .appliedBackgroundColor()
        }
    }

    private func getCategoryTranslations(_ category: QuestionCategory) -> (String, String) {
        if [QuestionCategory.denial, QuestionCategory.guiltBlame].contains(category) {
            return ([QuestionCategory.denial.localized, QuestionCategory.guiltBlame.localized].joined(separator: ", "),
                    "question_category_guilt_blame_denial_joined_description".localized())
        } else {
            return (category.localized, category.descriptionLocalized)
        }
    }

    private func color(for score: Double) -> Color {
        switch score {
        case 0.0..<2.0:
            return .lowScoreText
        case 2.0..<3.0:
            return .mediumScoreText
        case 3.0...:
            return .highScoreText
        default:
            return .text
        }
    }
}

#Preview {
    QuestionsCategoryScoreView(categoriesScore: QuestionCategoryScore.fixtureList())
}
