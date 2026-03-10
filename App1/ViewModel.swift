//
//  ViewModel.swift
//  App1
//
//  Created by İrem Atlı on 3.03.2026.
//

import Foundation
@Observable

class ViewModel {
    enum FetchStatus{
        case notStarted
        case fetching
        case success
        case failed(underlyingError: Error)
    }
    private(set) var homeStatus: FetchStatus = .notStarted
    private(set)  var videoIdStatus: FetchStatus = .notStarted
    private(set) var upcomingStatus: FetchStatus = .notStarted
    

    private let dataFetcher = DataFetcher()
    var trendingMovies: [Title] = []
    var trendingTV: [Title] = []
    var topRatedMovies: [Title] = []
    var upcomingMovies: [Title] = []
    var topRatedTV: [Title] = []
    var heroTitle = Title.previewTitles[0]
    var videoId =  ""
    
    func getTitles() async {
        homeStatus = .fetching
        
        do {
            trendingMovies = try await dataFetcher.fetchTitles(for: "movie", by: "trending")
            trendingTV = try await dataFetcher.fetchTitles(for: "tv", by: "trending")
           topRatedTV = try await dataFetcher.fetchTitles(for: "movie", by: "top_rated")
          topRatedMovies = try await dataFetcher.fetchTitles(for: "tv", by: "top_rated")
            
            if let title = trendingMovies.randomElement() {
                heroTitle = title
            }
            homeStatus = .success
        } catch {
            print(error)
            homeStatus = .failed(underlyingError: error)
             
        }
    }
    func getVideoId(for title: String) async {
        videoIdStatus = .fetching
         
        do {
            videoId = try await dataFetcher.fetchVideoId(for:  title)
            videoIdStatus = .success
        } catch  {
            print(error)
            videoIdStatus = .failed(underlyingError:  error)
        }
        
    }
    
    func getUpcomingMovies() async {
        upcomingStatus = .fetching
        do {
            upcomingMovies = try await dataFetcher.fetchTitles(for:  "movie", by:  "upcoming")
            upcomingStatus = .success
        } catch  {
            print(error)
            upcomingStatus = .failed(underlyingError:  error)
        }
    }
    
    
}
