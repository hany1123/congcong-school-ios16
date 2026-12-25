import SwiftUI

/// iOS 16 compatible replacement for SwiftUI.ContentUnavailableView (iOS 17+).
struct CompatContentUnavailableView: View {
    let title: String
    let systemImage: String
    let description: Text?

    init(_ title: String, systemImage: String, description: Text? = nil) {
        self.title = title
        self.systemImage = systemImage
        self.description = description
    }

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: systemImage)
                .font(.system(size: 44))
                .foregroundStyle(DuoColors.inkSofter)
            Text(title)
                .duoFont(.heading)
                .foregroundStyle(DuoColors.ink)
            description?
                .duoFont(.body)
                .foregroundStyle(DuoColors.inkMuted)
                .multilineTextAlignment(.center)
        }
        .padding(32)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
