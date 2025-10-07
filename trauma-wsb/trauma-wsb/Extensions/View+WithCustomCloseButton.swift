//
//  View+WithCustomCloseButton.swift
//  trauma
//
//  Created by Marcin Klisz on 23/02/2025.
//

import SwiftUI

struct CustomNavigation: ViewModifier {
    let dismissAction: DismissAction
    let withAlert: Bool
    let withLogo: Bool
    @State private var shouldAlertBePresented: Bool = false

    func body(content: Content) -> some View {
        content
            .navigationBarBackButtonHidden()
            .toolbar {
                ToolbarItem(placement: .navigation) {
                    Button {
                        if withAlert {
                            shouldAlertBePresented = true
                        } else {
                            dismissAction()
                        }
                    } label: {
                        Image(systemName: "xmark")
                    }
                }
                if withLogo {
                    ToolbarItem(placement: .principal) {
                        AppLogoView()
                    }
                }
            }
            .alert(
                "alert_description",
                isPresented: $shouldAlertBePresented
            ) {
                Button(role: .cancel) {
                    shouldAlertBePresented = false
                } label: {
                    Text("alert_continue_button")
                }
                Button(role: .destructive) {
                    dismissAction()
                } label: {
                    Text("alert_close_form")
                }
            }
    }
}

extension View {
    public func customNavigation(dismissAction: DismissAction,
                                 withAlert: Bool = true,
                                 withLogo: Bool = true) -> some View {
        modifier(
            CustomNavigation(dismissAction: dismissAction, withAlert: withAlert, withLogo: withLogo))
    }
}
