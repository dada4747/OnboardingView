//
//  HomeViewModel.swift
//  MVVMCombineSwiftiu
//
//  Created by Rahul on 20/08/25.
//

import Foundation
import Combine

@MainActor
final class HomeViewModel: ObservableObject {
    @Published var userName = ""
    @Published var stats = ""
    @Published var isLoading = false
    @Published var popupMessage: String? = nil
    
    private let useCase: HomeUseCase
    private var cancellables = Set<AnyCancellable>()
    
    init(useCase: HomeUseCase) {
        self.useCase = useCase
    }
    
    func loadHome() {
        isLoading = true
        
        useCase.execute()
            .sink { [weak self] completion in
                self?.isLoading = false
                if case let .failure(error) = completion {
                    self?.popupMessage = "❌ \(error.localizedDescription)"
                }
            } receiveValue: { [weak self] info in
                self?.userName = info.userName
                self?.stats    = info.stats
                self?.popupMessage = "✅ Data Loaded Successfully"
            }
            .store(in: &cancellables)
    }
}
