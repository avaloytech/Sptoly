import SwiftUI

struct PlaceRow: View {
    let place: Place
    let isSaved: Bool
    var body: some View {
        HStack(spacing: 13) {
            SceneArt(place: place).frame(width: 90, height: 92).clipShape(
                RoundedRectangle(cornerRadius: 15))
            VStack(alignment: .leading, spacing: 5) {
                HStack(alignment: .top) {
                    Text(place.name).font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(SpotStyle.ink).lineLimit(1)
                    Spacer(minLength: 0)
                    Label(String(format: "%.1f", place.rating), systemImage: "star.fill").font(
                        .system(size: 10, weight: .semibold)
                    ).foregroundStyle(Color(red: 0.74, green: 0.49, blue: 0.22))
                }
                Text(place.category.rawValue).font(.system(size: 11, weight: .medium)).foregroundStyle(
                    SpotStyle.green)
                Label(place.location, systemImage: "location.fill").font(.system(size: 10)).foregroundStyle(
                    SpotStyle.muted
                ).lineLimit(1)
                HStack(spacing: 5) {
                    ForEach(place.tags.prefix(2), id: \.self) {
                        Text($0).font(.system(size: 9, weight: .medium)).foregroundStyle(SpotStyle.muted)
                            .padding(.horizontal, 7).padding(.vertical, 4).background(
                                SpotStyle.paper, in: Capsule())
                    }
                }
            }
            Image(systemName: isSaved ? "bookmark.fill" : "bookmark")
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(SpotStyle.muted).frame(width: 29, height: 38)
        }.padding(9).background(.white, in: RoundedRectangle(cornerRadius: 19)).overlay(
            RoundedRectangle(cornerRadius: 19).stroke(.black.opacity(0.035), lineWidth: 1))
    }
}
