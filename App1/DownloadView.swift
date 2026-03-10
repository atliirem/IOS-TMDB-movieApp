//
//  DownloadView.swift
//  App1
//
//  Created by İrem Atlı on 9.03.2026.
//

import SwiftUI
import SwiftData

struct DownloadView: View {
    @Query var savedTitles:  [Title ]
    
    var body: some View {
        NavigationStack {
            if savedTitles.isEmpty {
                Text("")
                    .padding()
                    .font(.title3)
                    .bold()
            }
            else{
                VerticalListView(titles: savedTitles, canDelete: true)
            }
        }
    }
}

#Preview {
    DownloadView()
}
