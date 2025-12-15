import SwiftUI

public struct LoadingContainerView<
    DataLoader: LoadableScreenController,
    Content: View
>: View {
    @ObservedObject public var dataLoader: DataLoader
    public var content: (DataLoader.DataObject) -> Content
    
    public init(
        dataLoader: DataLoader,
        content: @escaping (DataLoader.DataObject) -> Content
    ) {
        self.dataLoader = dataLoader
        self.content = content
    }
    
    public var body: some View {
        Group {
            switch dataLoader.loadingState {
            case .idle:
                Color.clear
                    .onAppear(perform: { dataLoader.load() })
                
            case .loading:
                DefaultLoadingScreen()
                
            case .error(let error):
                LoadingResultScreen(
                    template: .errorStyle(
                        error: error,
                        didSelectRetry: { dataLoader.load() }
                    ),
                    bottomContent: {
                        Button(action: {
                            NotificationCenter.default.post(Notification(name: .init("cry-for-help")))
                        }) {
                            Text("Get help")
                                .foregroundStyle(Color.ijInteractive)
                                .padding()
                        }
                    }
                )
                
            case .loaded(let value):
                content(value)
            }
        }
        .animation(.linear(duration: 0.05), value: dataLoader.loadingState.isError)
        .animation(.default, value: dataLoader.loadingState.isLoaded)
    }
}
