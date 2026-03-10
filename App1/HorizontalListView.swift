import SwiftUI

struct HorizontalListView: View {
    var header: String
    var titles: [Title]
    let onSelect : (Title) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(header)
                .font(.title2)
                .bold()
                .padding(.horizontal, 10)
            
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: 12) {
                    ForEach(titles) { title in
                        if let poster = title.posterPath, let url = URL(string: poster) {
                            AsyncImage(url: url) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 120, height: 200)
                                    .clipped()
                                    .cornerRadius(8)
                            } placeholder: {
                                ProgressView()
                            }
                                    .frame(width: 120, height: 200)
                                    .onTapGesture {
                                        onSelect(title)
                                    
                            }
                        } else {
                            Color.gray
                                .frame(width: 120, height: 200)
                                .cornerRadius(8)
                        }
                    }
                }
                .padding(.horizontal, 10)
            }
        }
        .padding(.vertical, 5)
    }
}

#Preview {
    HorizontalListView(header: Constants.trendingMovieString, titles: Title.previewTitles){ title in
    }
}
