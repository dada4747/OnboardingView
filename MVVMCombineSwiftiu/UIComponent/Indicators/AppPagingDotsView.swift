//
//  PagingDotsView.swift
//  MVVMCombineSwiftiu
//
//  Created by Rahul on 20/08/25.
//


import SwiftUI
import SwiftUI

struct AppPagingDotsView: View {
    let totalCount: Int
    let currentIndex: Int
    let activeColor: Color
    let inactiveColor: Color
    let onTap: ((Int) -> Void)?

    var body: some View {
        if totalCount > 1 {
            HStack(spacing: 8) {
                ForEach(0..<totalCount, id: \.self) { index in
                    PagingDotView(
                        isActive: index == currentIndex,
                        activeColor: activeColor,
                        inactiveColor: inactiveColor
                    )
                    .onTapGesture {
                        UIImpactFeedbackGenerator(style: .light).impactOccurred()
                        onTap?(index)
                    }
                    .accessibilityLabel("Page \(index + 1)")
                    .accessibilityValue(index == currentIndex ? "Current page" : "")
                }
            }
            .animation(.easeInOut(duration: 0.3), value: currentIndex)
        }
    }
}

struct PagingDotView: View {
    let isActive: Bool
    let activeColor: Color
    let inactiveColor: Color

    var body: some View {
        Circle()
            .fill(isActive ? activeColor : inactiveColor)
            .frame(width: isActive ? 12 : 8, height: isActive ? 12 : 8)
    }
}

#Preview{
    AppPagingDotsView(totalCount: 3, currentIndex: 2, activeColor: .appPrim, inactiveColor: .appPrim.opacity(0.3)) { index in
        print(index)
    }
}
