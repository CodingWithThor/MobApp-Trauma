//
//  CategoryDescriptionButton.swift
//  trauma
//
//  Created by Mateusz Piernicki on 29/05/2025.
//

import SwiftUI

struct CategoryDescriptionButton: View {
    let categoryScore: QuestionCategoryScore
    let categoryIndex: Int
    @State private var presentCategoryDescription: Bool = false

    var body: some View {
        Text("\(categoryIndex+1).")
            .padding(3)
            .contentShape(Rectangle())
            .onTapGesture {
                presentCategoryDescription = true
            }
            .popover(isPresented: $presentCategoryDescription) {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Spacer()
                        Text("categories_result_description_header")
                            .bold()
                            .font(.headline)
                        Spacer()
                    }
                    Spacer()
                    HStack(alignment: .firstTextBaseline, spacing: 0) {
                        Text("\(categoryIndex+1).")
                        VStack(alignment: .leading, spacing: 0) {
                            Text(categoryScore.categoryName.localized + ",")
                                .bold()
                            JustifiedText(categoryScore.categoryName.descriptionLocalized)
                        }
                    }
                    Spacer()
                }
                .padding(12)
                .appliedBackgroundColor()
                .presentationDetents([.medium])
            }
    }
}


#Preview {
    CategoryDescriptionButton(categoryScore: .fixture(), categoryIndex: 0)
}
