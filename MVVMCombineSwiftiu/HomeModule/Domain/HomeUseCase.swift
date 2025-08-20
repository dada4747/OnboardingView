//
//  HomeUseCase.swift
//  MVVMCombineSwiftiu
//
//  Created by Rahul on 20/08/25.
//
import Foundation
import Combine

struct HomeUseCase {
    private let repository: HomeRepositoryProtocol
    
    init(repository: HomeRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() -> AnyPublisher<HomeInfo, Error> {
        repository.fetchHomeInfo()
    }
}
