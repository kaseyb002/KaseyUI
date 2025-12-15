import SwiftUI

public struct CustomLoadingContainerView<
    DataLoader: LoadableScreenController,
    Content: View,
    LoadingView: View
>: View {
    @ObservedObject public var dataLoader: DataLoader
    public var content: (DataLoader.DataObject) -> Content
    @ViewBuilder private let loadingView:  () -> LoadingView
    private let animateStateTransitions: Bool

    public init(
        animateStateTransitions: Bool = true,
        dataLoader: DataLoader,
        content: @escaping (DataLoader.DataObject) -> Content,
        @ViewBuilder loadingView: @escaping () -> LoadingView
    ) {
        self.animateStateTransitions = animateStateTransitions
        self.dataLoader = dataLoader
        self.content = content
        self.loadingView = loadingView
    }
    
    public var body: some View {
        ZStack {
            switch dataLoader.loadingState {
            case .idle:
                Color.clear
                    .onAppear(perform: { dataLoader.load() })
                
            case .loading:
                loadingView()
                
            case .error(let error):
                LoadingResultScreen(
                    template: .errorStyle(
                        error: error,
                        didSelectRetry: { dataLoader.load() }
                    )
                )
                
            case .loaded(let value):
                content(value)
            }
        }
        .animation(.linear(duration: 0.05), value: dataLoader.loadingState.isError)
        .animation(animateStateTransitions ? .easeInOut(duration: 0.2) : nil, value: dataLoader.loadingState.isLoaded)
    }
}
