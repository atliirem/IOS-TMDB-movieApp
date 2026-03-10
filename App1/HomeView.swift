import SwiftUI
import SwiftData

struct HomeView: View {
    @State var viewModel = ViewModel()
    @State private var titleDetailPath = NavigationPath()
    @State private var isSaved = false
    @Environment(\.modelContext) var modelContext
    
    var body: some View {
        NavigationStack(path: $titleDetailPath) {
            GeometryReader { geo in
                ScrollView(.vertical) {
                    switch viewModel.homeStatus {
                    case .notStarted:
                        EmptyView()
                    case .fetching:
                        ProgressView()
                    case .success:
                        LazyVStack {
                            AsyncImage(url: URL(string: viewModel.heroTitle.posterPath ?? "")) { image in
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .overlay {
                                        LinearGradient(
                                            stops: [
                                                Gradient.Stop(color: .clear, location: 0.8),
                                                Gradient.Stop(color: .gradient.opacity(0.7), location: 1)
                                            ],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    }
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: geo.size.width, height: geo.size.height * 0.80)
                            
                            HStack {
                                Button {
                                    titleDetailPath.append(viewModel.heroTitle)
                                } label: {
                                    Text(Constants.playString)
                                        .ghostButton()
                                }
                                
                                Button {
                                    modelContext.insert(viewModel.heroTitle)
                                    try? modelContext.save()
                                    withAnimation(.easeInOut(duration: 0.3)) {
                                        isSaved = true
                                    }
                                } label: {
                                    Text(isSaved ? "✓ In Watchlist" : Constants.downloadString)
                                        .ghostButton(isSaved: isSaved)
                                }
                                .disabled(isSaved)
                            }
                        }
                    case .failed(let error):
                        Text("Error: \(error.localizedDescription)")
                    }
                    
                    HorizontalListView(header: Constants.trendingMovieString, titles: viewModel.trendingMovies) { title in
                        titleDetailPath.append(title)
                    }
                    HorizontalListView(header: Constants.trendingTVString, titles: viewModel.trendingTV) { title in
                        titleDetailPath.append(title)
                    }
                    HorizontalListView(header: Constants.topRatedMovieString, titles: viewModel.topRatedMovies) { title in
                        titleDetailPath.append(title)
                    }
                    HorizontalListView(header: Constants.topRatedTVString, titles: viewModel.topRatedTV) { title in
                        titleDetailPath.append(title)
                    }
                }
                .task {
                    await viewModel.getTitles()
                }
            }
            .navigationDestination(for: Title.self) { title in
                TitleDetailView(title: title)
            }
        }
    }
}

#Preview {
    HomeView()
}
