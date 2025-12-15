import SwiftUI

open class BaseLoadingController<DataObject: Sendable>: ObservableObject, LoadableScreenController {
    @Published public var loadingState: LoadingState<DataObject> = .idle
    
    public init() {}
    
    open func load() { /* abstract */ }
}
