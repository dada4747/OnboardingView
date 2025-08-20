//
//  HomeInfo.swift
//  MVVMCombineSwiftiu
//
//  Created by Rahul on 20/08/25.
//


struct HomeInfo {
    let userName: String
    let stats: String
}

struct UserResponse: Decodable {
    let name: String
}

struct StatsResponse: Decodable {
    let messages: Int
    let bookings: Int
}
