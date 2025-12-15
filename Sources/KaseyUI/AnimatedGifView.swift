import SwiftUI
import SDWebImageSwiftUI

public struct AnimatedGifView: View {
    public let url: URL
    
    public init(url: URL) {
        self.url = url
    }
    
    public var body: some View {
        AnimatedImage(url: url)
            .resizable()
            .scaledToFit()
    }
}
