//
//  HomeServiceProtocol.swift
//  MVVMCombineSwiftiu
//
//  Created by Rahul on 20/08/25.
//

import Foundation
import Combine
protocol HomeServiceProtocol {
    func fetchUser() -> AnyPublisher<UserResponse, Error>
    func fetchStats() -> AnyPublisher<StatsResponse, Error>
}

final class HomeService: HomeServiceProtocol {
    func fetchUser() -> AnyPublisher<UserResponse, Error> {
        let url = URL(string: "https://raw.githubusercontent.com/dada4747/Employee-PayRoll-Service/refs/heads/master/user.json")! // replace
        return URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: UserResponse.self, decoder: JSONDecoder())
            .eraseToAnyPublisher()
    }

    func fetchStats() -> AnyPublisher<StatsResponse, Error> {
        let url = URL(string: "https://raw.githubusercontent.com/dada4747/Employee-PayRoll-Service/refs/heads/master/dashboard")! // replace
        return URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: StatsResponse.self, decoder: JSONDecoder())
            .eraseToAnyPublisher()
    }
}
