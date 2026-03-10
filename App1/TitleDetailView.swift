import SwiftUI
import SwiftData

struct TitleDetailView: View {
    let title: Title
    @State var viewModel = ViewModel()
    @Environment(\.modelContext) var modelContext
    @State private var isSaved = false

    var titleName: String {
        (title.name ?? title.title) ?? ""
    }

    var body: some View {
        GeometryReader { geometry in
            switch viewModel.videoIdStatus {
            case .notStarted:
                EmptyView()

            case .fetching:
                ProgressView()
                    .frame(width: geometry.size.width, height: geometry.size.height)

            case .success:
                ScrollView {
                    LazyVStack(alignment: .leading) {
                        YoutubePlayer(videoId: viewModel.videoId)
                            .aspectRatio(1.3, contentMode: .fit)

                        Text(titleName)
                            .bold()
                            .font(.title2)
                            .padding(5)

                        Text(title.overview ?? "")
                            .padding(5)

                        HStack {
                            Spacer()
                            Button {
                                let saveTitle = title
                                saveTitle.title = titleName
                                modelContext.insert(saveTitle)
                                try? modelContext.save()
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    isSaved = true
                                }
                            } label: {
                                Text(isSaved ? "✓ In Watchlist" : Constants.downloadString)
                                    .ghostButton(isSaved: isSaved)
                            }
                            .disabled(isSaved)
                            Spacer()
                        }
                    }
                }

            case .failed(let error):
                Text(error.localizedDescription)
            }
        }
        .task {
            await viewModel.getVideoId(for: titleName)
        }
    }
}

#Preview {
    TitleDetailView(title: Title.previewTitles[0])
}
