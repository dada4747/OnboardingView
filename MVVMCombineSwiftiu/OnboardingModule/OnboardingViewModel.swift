//
//  OnboardingViewModel.swift
//  MVVMCombineSwiftiu
//
//  Created by Rahul on 20/08/25.
//

import Foundation

class OnboardingViewModel: ObservableObject {
    
    @Published var currentIndex: Int = 0
    
    let pages: [OnboardingPage] = [
        OnboardingPage(bgImage: "ic_onboarding1", frontImage: "ic_onboardingFront1", title: "Welcome to Tavel", subtitle: "Seamlessly book flights, hotels, and transport – adventure is just a tap away"),
        OnboardingPage(bgImage: "ic_onboarding2", frontImage: "ic_onboardingFront2", title: "Plan your journey with ease",subtitle: "Find the best deals on flights, hotels, and more – start your next adventure today"),
        OnboardingPage(bgImage: "ic_onboarding3", frontImage: "ic_onboardingFront3", title: "Book flights, hotels, and more", subtitle: "Plan, book, and explore with ease – hassle-free travel at your fingertips")
    ]
    var isLastPage: Bool {
        currentIndex == pages.count - 1
    }
    func next() {
        if !isLastPage {
            currentIndex += 1
        }
    }
}
