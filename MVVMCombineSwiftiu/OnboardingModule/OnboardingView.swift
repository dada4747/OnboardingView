//
//  OnboardingView.swift
//  MVVMCombineSwiftiu
//
//  Created by Rahul on 20/08/25.
//

import SwiftUI

struct OnboardingView: View {
    @StateObject private var viewModel = OnboardingViewModel()
    @AppStorage("isLoggedIn") private var isLoggedIn = false
    @State private var showLogin = false

    var body: some View {
        VStack {
            OnboardingImageView(
                bgImage: viewModel.pages[viewModel.currentIndex].bgImage,
                frontImage: viewModel.pages[viewModel.currentIndex].frontImage
            )

            OnboardingTextView(
                title: viewModel.pages[viewModel.currentIndex].title,
                subtitle: viewModel.pages[viewModel.currentIndex].subtitle
            )

            Spacer()

            HStack {
               AppPagingDotsView(
                    totalCount: viewModel.pages.count,
                    currentIndex: viewModel.currentIndex,
                    activeColor: .appPrim,
                    inactiveColor: .appPrim.opacity(0.3),
                    onTap: { viewModel.currentIndex = $0 }
                )
                .padding(.leading, 20)

                Spacer()

                Button(action: {
                    if viewModel.isLastPage {
                        showLogin = true
                    } else {
                        viewModel.next()
                    }
                }) {
                    Image(viewModel.isLastPage ? "ic_user" : "arrow-right")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 24, height: 24)
                            .foregroundColor(.white)
                            .padding()
                            .background(.appPrim)
                            .cornerRadius(12)
                }
                .frame(width: 52,height: 52)
                .padding(.trailing, 20)
            }
            .padding(.bottom, 16)
        }
        .fullScreenCover(isPresented: $showLogin) {
            HomeView()
        }
    }
}
#Preview {
    OnboardingView()

}
struct OnboardingImageView: View {
    let bgImage: String
    let frontImage: String

    var body: some View {
        ZStack(alignment: .bottom) {
            Image(bgImage)
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            Image(frontImage)
                .resizable()
                .scaledToFit()
                .frame(height: 409)
        }
    }
}
struct OnboardingTextView: View {
    let title: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(title)
                .font(.headline)
            Text(subtitle)
                .font(.subheadline)
        }
        .padding(.horizontal, 20)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
