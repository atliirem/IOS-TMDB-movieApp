//
//  Constants.swift
//  App1
//
//  Created by İrem Atlı on 2.03.2026.
//

import Foundation
import SwiftUI


struct Constants {
    static let homeString = "Home"
    static let upcomingString = "Upcoming"
    static let searchString = "Search"
    static let downloadString = "Watchlist "
    static let watchListButton = "My Watchlist"
    static let playString = "Play"
    static let trendingMovieString = "Trending Movies"
    static let trendingTVString = "Trending TV"
    static let topRatedMovieString = "Top Rated Movies"
    static let topRatedTVString = "Top Rated TV"
    static let movieSearchString = "Movie Search"
    static let tvSearchString = "TV Search"
    
    static let moviePlaceHolderString = "Search for a movie"
    static let tvPlaceHolderString = "Search for a TV Show"
    

    static let homeIconString = "house"
    static let upcomingIconString = "play.circle"
    static let searchIconString = "magnifyingglass"
    static let downloadIconString = "checkmark.circle"
    static let tvIconString = "tv"
    static  let movieIconString = "movieclapper"
    
    static let testTitleURL = "https://image.tmdb.org/t/p/w500/nnl6OWkyPpuMm595hmAxNW3rZFn.jpg"
    static let testTitleURL2 = "https://image.tmdb.org/t/p/w500/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg"
    static let testTitleURL3 = "https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg"
    
    static let posterURLStart = "https://image.tmdb.org/t/p/w500/"
    
    static func addPosterPath(to titles: inout[Title]){
        for index in titles.indices{
            if let path = titles[index].posterPath{
                titles[index].posterPath = Constants.posterURLStart + path
            }
        }
    }
    }

enum YoutubeURLString : String {
    case trailer = "trailer"
    case queryShorten = "q"
    case space = ""
    case key = "key"
}

extension View {
    func ghostButton(isSaved: Bool = false) -> some View {
        self
            .frame(width: isSaved ? 140 : 100, height: 60)
            .foregroundColor(isSaved ? .green : .buttonBorder)
            .bold()
            .background {
                RoundedRectangle(cornerRadius: 20, style: .continuous, )
                    .stroke(isSaved ? .green : .buttonBorder, lineWidth: 2)
            }
            .animation(.easeInOut(duration: 0.3), value: isSaved)
    }
}
