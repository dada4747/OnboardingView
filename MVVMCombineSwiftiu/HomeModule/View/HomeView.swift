//
//  HomeView.swift
//  MVVMCombineSwiftiu
//
//  Created by Rahul on 20/08/25.
//

import SwiftUI
import Combine

struct HomeView: View {
    @StateObject var viewModel: HomeViewModel
    
    init(viewModel: HomeViewModel? = nil) {
        if let viewModel = viewModel {
            _viewModel = StateObject(wrappedValue: viewModel)
        } else {
            // Build entire dependency graph
            let service     = HomeService()
            let repository  = HomeRepository(service: service)
            let useCase     = HomeUseCase(repository: repository)
            let vm          = HomeViewModel(useCase: useCase)
            _viewModel      = StateObject(wrappedValue: vm)
        }
    }
    
    var body: some View {
        ZStack {
            VStack(spacing: 16) {
                Text("Welcome \(viewModel.userName)")
                    .font(.title2)
                
                Text(viewModel.stats)
                
                Button("Load Home") {
                    viewModel.loadHome()
                }
                .buttonStyle(.borderedProminent)
            }
            
            if viewModel.isLoading {
                ProgressView()
            }
            
            if let message = viewModel.popupMessage {
                VStack {
                    Text(message)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(radius: 8)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.black.opacity(0.3))
                .onTapGesture {
                    viewModel.popupMessage = nil
                }
            }
        }
        .padding()
    }
}

#Preview {
    HomeView()
}
