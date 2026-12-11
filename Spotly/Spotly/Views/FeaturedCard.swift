import SwiftUI

struct FeaturedCard: View {
    let place: Place
    let isSaved: Bool
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .topTrailing) {
                SceneArt(place: place).frame(height: 174)
                Image(systemName: isSaved ? "bookmark.fill" : "bookmark")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(SpotStyle.ink).frame(width: 36, height: 36)
                    .background(.white.opacity(0.92), in: Circle()).padding(13)
            }
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(place.name).font(.system(size: 20, weight: .semibold))
                    Spacer()
                    Label(String(format: "%.1f", place.rating), systemImage: "star.fill").font(
                        .system(size: 12, weight: .semibold)
                    ).foregroundStyle(Color(red: 0.74, green: 0.49, blue: 0.22))
                }
                Label(place.location, systemImage: "location.fill").font(.system(size: 12)).foregroundStyle(
                    SpotStyle.muted)
                Text("A quiet corner for ideas to find their way.").font(.system(size: 12))
                    .foregroundStyle(SpotStyle.muted)
            }.padding(15)
        }.background(.white).clipShape(RoundedRectangle(cornerRadius: 21)).overlay(
            RoundedRectangle(cornerRadius: 21).stroke(.black.opacity(0.035), lineWidth: 1)
        ).shadow(color: .black.opacity(0.055), radius: 16, y: 7)
    }
}
