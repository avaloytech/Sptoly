import SwiftUI

struct PlaceDetailView: View {
    let place: Place
    @Environment(SpotlyStore.self) private var store

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 21) {
                SceneArt(place: place).frame(height: 300).clipShape(RoundedRectangle(cornerRadius: 26))
                    .overlay(alignment: .topTrailing) {
                        Button {
                            store.toggleSaved(place.id)
                        } label: {
                            Image(systemName: store.isSaved(place.id) ? "bookmark.fill" : "bookmark")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundStyle(SpotStyle.ink)
                                .frame(width: 46, height: 46)
                                .background(.white, in: Circle())
                        }
                        .buttonStyle(.plain)
                        .padding(15)
                    }
                VStack(alignment: .leading, spacing: 10) {
                    Text(place.category.rawValue.uppercased()).font(.system(size: 10, weight: .bold))
                        .tracking(1.6).foregroundStyle(SpotStyle.green)
                    HStack(alignment: .firstTextBaseline) {
                        Text(place.name).font(.system(size: 31, weight: .semibold))
                            .foregroundStyle(SpotStyle.ink)
                        Spacer()
                        Label(String(format: "%.1f", place.rating), systemImage: "star.fill").font(
                            .system(size: 14, weight: .semibold)
                        ).foregroundStyle(Color(red: 0.74, green: 0.49, blue: 0.22))
                    }
                    Label(place.location, systemImage: "location.fill").font(.system(size: 13))
                        .foregroundStyle(SpotStyle.muted)
                    Text(place.description).font(.system(size: 15)).foregroundStyle(
                        SpotStyle.ink.opacity(0.8)
                    ).lineSpacing(5).padding(.top, 4)
                }
                HStack(spacing: 12) {
                    InfoTile(symbol: "clock", title: "HOURS", value: place.hours)
                    InfoTile(
                        symbol: "star.fill", title: "RATING",
                        value: "\(String(format:"%.1f",place.rating)) / 5"
                    )
                }
                VStack(alignment: .leading, spacing: 12) {
                    Text("The good-to-knows").font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(SpotStyle.ink)
                    LazyVGrid(
                        columns: [GridItem(.flexible()), GridItem(.flexible())], alignment: .leading,
                        spacing: 10
                    ) {
                        ForEach(place.tags, id: \.self) { tag in
                            HStack(spacing: 7) {
                                Image(systemName: tagIcon(tag)).foregroundStyle(SpotStyle.green)
                                Text(tag).foregroundStyle(SpotStyle.ink)
                            }.font(.system(size: 12, weight: .medium)).padding(11).frame(
                                maxWidth: .infinity, alignment: .leading
                            ).background(.white, in: RoundedRectangle(cornerRadius: 13))
                        }
                    }
                }
            }.padding(20).padding(.top, 10)
        }.background(SpotStyle.paper.ignoresSafeArea()).toolbar(.hidden, for: .navigationBar).toolbar(
            .visible, for: .navigationBar
        ).toolbarBackground(SpotStyle.paper, for: .navigationBar).toolbarBackground(
            .visible, for: .navigationBar
        ).navigationTitle("").navigationBarTitleDisplayMode(.inline)
    }
    private func tagIcon(_ tag: String) -> String {
        if tag.contains("Wi-Fi") {
            "wifi"
        } else if tag.contains("Quiet") {
            "speaker.slash.fill"
        } else if tag.contains("Outdoor") {
            "sun.max.fill"
        } else if tag.contains("Free") {
            "gift.fill"
        } else if tag.contains("Late") {
            "moon.fill"
        } else if tag.contains("Budget") {
            "tag.fill"
        } else {
            "checkmark.circle.fill"
        }
    }
}
