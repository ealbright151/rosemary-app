//
//  Popup.swift
//  Playing in Swift
//
//  Created by Erin Albright Poulsen on 6/15/26.
//

import SwiftUI

struct Popup <PopupContent: View>: ViewModifier {
    @Binding var isPresented: Bool
    
    let duration: Double = 4.0
    
    let view: () -> PopupContent
    
    @State private var scale: CGFloat = 0.5
    
    func body(content: Content) -> some View {
        ZStack {
            content
            if isPresented {
                view()
                    .scaleEffect(scale)
                    .onAppear {
                        withAnimation(.spring(
                            response: 0.4,
                            dampingFraction: 0.5,  // ← lower = more bounce
                            blendDuration: 0
                        )) {
                            scale = 1.0  // ← animates up to full size
                        }
                        
                        Task {
                            try? await Task.sleep(for: .seconds(duration))
                            withAnimation(.spring(response: 0.2, dampingFraction: 0.7)) {
                                scale = 0.5  // ← shrinks back down before dismissing
                            }
                            try? await Task.sleep(for: .seconds(0.3))
                            isPresented = false
                        }
                    }
                    .onDisappear {
                        scale = 0.5  // ← resets for next time
                    }
            }
        }
    }
}

extension View {
    public func popup<PopupContent: View>(
        isPresented: Binding<Bool>,
        view: @escaping () -> PopupContent
    ) -> some View {
        self.modifier(
            Popup(isPresented: isPresented, view: view) // ← uses the struct, not itself
        )
    }
}
