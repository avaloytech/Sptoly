import SwiftUI

struct SavedView: View {
    @Environment(SpotlyStore.self) private var store

    private var savedPlaces: [PlaceRecord] {
        store.places.filter(\.isSaved)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Your little list")
                        .font(.system(size: 32, weight: .regular))
                        .foregroundStyle(SpotStyle.ink)
                        .padding(.top, 14)
                    Text("Places worth coming back to.")
                        .font(.system(size: 14))
                        .foregroundStyle(SpotStyle.muted)
                        .padding(.top, -13)

                    if savedPlaces.isEmpty {
                        EmptyState(
                            symbol: "bookmark",
                            title: "Save a spot for later",
                            message: "Open any place and tap the bookmark. It will be waiting here."
                        )
                        .padding(.top, 42)
                    } else {
                        ForEach(savedPlaces) { record in
                            NavigationLink(destination: PlaceDetailView(place: record.place)) {
                                PlaceRow(place: record.place, isSaved: true)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 25)
            }
            .background(SpotStyle.paper.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}
