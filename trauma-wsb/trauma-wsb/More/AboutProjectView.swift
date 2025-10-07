//
//  AboutProjectView.swift
//  trauma
//
//  Created by Marcin Klisz on 19/05/2025.
//

import SwiftUI

struct AboutProjectView: View {
    let iOSTeam = ["Jakub Troka", "Marcin Klisz", "Mateusz Piernicki", "Błażej Drucis"]

    let androidTeam = ["Szymon Tracz", "Hubert Parylak", "Kacper Świderski", "Mateusz Małopolski"]

    let serverSideTeam = [
        "Dawid Pionk",
        "Bartosz Socha",
        "Łukasz Wróblewski",
        "Jakub Kawko",
        "Kamil Kuszel",
        "Mateusz Broekere"]

    let sourcesList = [
        "about_project_sources_list_first",
        "about_project_sources_list_second",
        "about_project_sources_list_third"
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("about_project_section_one")
                Text("about_project_section_two")
                Text("about_project_section_three")
                sourcesDescription
                ownershipSection
                authorsSection
            }
            .padding(24)
            .navigationBarWithLogo()
        }
        .appliedBackgroundColor()
    }

    private var authorsSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            header(for: "about_project_authors_section")
            Text("about_project_dev_team_description" )
            header(for: "about_project_authors_ios_team_section")
            ForEach(iOSTeam, id: \.self) { member in
                Text(" - \(member)")
            }
            .padding(.bottom, 24)
            header(for: "about_project_authors_android_team_section")
            ForEach(androidTeam, id: \.self) { member in
                Text(" - \(member)")
            }
            .padding(.bottom, 24)
            header(for: "about_project_authors_server_side_team_section")
            ForEach(serverSideTeam, id: \.self) { member in
                Text(" - \(member)")
            }
        }
    }

    private var ownershipSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            header(for: "about_project_ownership_label")
            Text("about_project_ownership_description")
            Text("about_project_ownership_textlink")
                .padding(.bottom, 4)
            Button("about_project_ownership_textlink_label") {

            }
        }
    }

    @ViewBuilder
    private var sourcesDescription: some View {
        VStack(alignment: .leading, spacing: 4) {
            header(for: "about_project_sources_label")
            Text("about_project_sources_description")
            ForEach(sourcesList, id: \.self) { source in
                HStack(alignment: .firstTextBaseline) {
                    Text("•")
                    Text(source.localized())
                }
            }
        }
    }

    private func header(for text: String) -> some View {
        return Text(text.localized())
            .bold()
            .foregroundStyle(Color.accent)
            .padding([.top, .bottom], 8)
    }
}

#Preview {
    AboutProjectView()
}
