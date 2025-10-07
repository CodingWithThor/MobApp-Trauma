//
//  UserTermsAgreementView.swift
//  trauma-wsb
//
//  Created by Jakub Troka on 10/1/25.
//

import SwiftUI

struct UserTermsAgreementView: View {
    @AppStorage("UserEULAConsent") private var userEULAConsent: Bool = false

    var body: some View {
        VStack(spacing: 20) {
            Text("User_Terms_Agreement_ToC")
                .font(.title)
                .bold()
                .multilineTextAlignment(.center)

            Text("User_Terms_Agreement_read_request")
                .font(.body)
                .multilineTextAlignment(.center)
                .padding()

            Toggle("User_Terms_Agreement_agree", isOn: $userEULAConsent)
                .padding()

            Button("User_Terms_Agreement_continue") {

            }
            .buttonStyle(PrimaryButtonStyle())
            .disabled(!userEULAConsent)
        }
        .padding()
        .appliedBackgroundColor()
    }
}

struct UserTermsAgreementView_Previews: PreviewProvider {
    static var previews: some View {
        UserTermsAgreementView()
    }
}
