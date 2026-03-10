//
//  YoutubeSearchResponse.swift
//  App1
//
//  Created by İrem Atlı on 6.03.2026.
//

import Foundation

struct YoutubeSearchResponse: Codable {
    let items :  [ItemProperties]?
}

struct ItemProperties: Codable {
    let id : IdProperties?
}

struct IdProperties: Codable {
    let videoId : String?
}
