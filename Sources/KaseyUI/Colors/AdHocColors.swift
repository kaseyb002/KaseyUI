import SwiftUI

extension UIColor {
    public static let cardBackBackground: UIColor = UIColor(
        resource: .cardBackBackground
    )
}

extension Color {
    public static var cardBackBackground: Color {
        .init(uiColor: .cardBackBackground)
    }
}
