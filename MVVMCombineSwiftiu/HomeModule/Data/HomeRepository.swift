//
//  HomeRepositoryProtocol.swift
//  MVVMCombineSwiftiu
//
//  Created by Rahul on 20/08/25.
//


import Combine
import Foundation
protocol HomeRepositoryProtocol {
    func fetchHomeInfo() -> AnyPublisher<HomeInfo, Error>
}

final class HomeRepository: HomeRepositoryProtocol {
    
    private let service: HomeServiceProtocol
    
    init(service: HomeServiceProtocol) {
        self.service = service
    }
    
    func fetchHomeInfo() -> AnyPublisher<HomeInfo, Error> {
        Publishers.Zip(
            service.fetchUser(),
            service.fetchStats()
        )
        .map { userResponse, statsResponse in
            HomeInfo(
                userName: userResponse.name,
                stats: "\(statsResponse.messages) new messages • \(statsResponse.bookings) new bookings"
            )
        }
        .eraseToAnyPublisher()
    }
}
