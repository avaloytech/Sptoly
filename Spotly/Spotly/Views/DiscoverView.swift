import SwiftUI

struct DiscoverView: View {
    @Environment(SpotlyStore.self) private var store
    @State private var searchText = ""
    @State private var selectedTags: Set<String> = []

    private let tags = ["Free Wi-Fi", "Quiet", "Late Night", "Budget-Friendly", "Outdoor Seating"]

    private var isFiltering: Bool {
        !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || !selectedTags.isEmpty
    }

    private var results: [PlaceRecord] {
        store.filteredPlaces(searchText: searchText, selectedTags: selectedTags)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 26) {
                    header
                    searchField
                    if isFiltering {
                        searchResults
                    } else {
                        featured
                        categories
                        popular
                    }
                }
                .padding(.horizontal, 22)
                .padding(.top, 12)
                .padding(.bottom, 28)
            }
            .background(SpotStyle.paper.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 9) {
                Image(systemName: "location.circle.fill").font(.system(size: 17))
                Text("UNITED STATES").font(.system(size: 11, weight: .bold)).tracking(1.6)
                Spacer()
                Image(systemName: "sun.max.fill")
                    .foregroundStyle(Color(red: 0.83, green: 0.59, blue: 0.29))
            }
            .foregroundStyle(SpotStyle.muted)

            HStack(alignment: .lastTextBaseline, spacing: 5) {
                Text("Find your").font(.system(size: 35, weight: .regular))
                Text("spot.").font(.system(size: 37, weight: .bold))
                    .foregroundStyle(SpotStyle.green)
            }
            .foregroundStyle(SpotStyle.ink)
            Text("Little places. Big moments.").font(.system(size: 14))
                .foregroundStyle(SpotStyle.muted)
        }
    }

    private var searchField: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 11) {
                Image(systemName: "magnifyingglass").foregroundStyle(SpotStyle.green)
                TextField("Search places, vibes, neighborhoods", text: $searchText)
                    .font(.system(size: 14))
                    .autocorrectionDisabled()
            }
            .padding(.horizontal, 15)
            .frame(height: 52)
            .background(.white, in: RoundedRectangle(cornerRadius: 16))
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(SpotStyle.green.opacity(0.10), lineWidth: 1))

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(tags, id: \.self) { tag in
                        Button {
                            if selectedTags.contains(tag) {
                                selectedTags.remove(tag)
                            } else {
                                selectedTags.insert(tag)
                            }
                        } label: {
                            Text(tag)
                                .font(.system(size: 12, weight: .medium))
                                .padding(.horizontal, 13)
                                .padding(.vertical, 8)
                                .foregroundStyle(selectedTags.contains(tag) ? .white : SpotStyle.muted)
                                .background(selectedTags.contains(tag) ? SpotStyle.green : .white, in: Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }

    private var featured: some View {
        VStack(alignment: .leading, spacing: 13) {
            sectionTitle("Made for your next chapter", eyebrow: "TODAY'S PICK", action: nil)
            if let record = store.places.first {
                NavigationLink(destination: PlaceDetailView(place: record.place)) {
                    FeaturedCard(place: record.place, isSaved: record.isSaved)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var categories: some View {
        VStack(alignment: .leading, spacing: 13) {
            sectionTitle("Explore by mood", eyebrow: "A GOOD PLACE FOR", action: "See all")
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 11) {
                    ForEach(SpotCategory.allCases) { category in
                        if let record = store.places.first(where: { $0.categoryName == category.rawValue }) {
                            NavigationLink(destination: PlaceDetailView(place: record.place)) {
                                CategoryTile(
                                    category: category,
                                    count: store.places.filter { $0.categoryName == category.rawValue }.count
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
        }
    }

    private var popular: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionTitle("Loved around here", eyebrow: "COMMUNITY FAVORITES", action: "See all")
            ForEach(store.places.filter { $0.rating >= 4.7 }.prefix(4)) { record in
                NavigationLink(destination: PlaceDetailView(place: record.place)) {
                    PlaceRow(place: record.place, isSaved: record.isSaved)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var searchResults: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionTitle("Places for you", eyebrow: "SEARCH RESULTS", action: nil)
            if results.isEmpty {
                EmptyState(
                    symbol: "magnifyingglass",
                    title: "No places found",
                    message: "Try a different word or remove one of the filters."
                )
            } else {
                ForEach(results) { record in
                    NavigationLink(destination: PlaceDetailView(place: record.place)) {
                        PlaceRow(place: record.place, isSaved: record.isSaved)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private func sectionTitle(_ title: String, eyebrow: String, action: String?) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(eyebrow).font(.system(size: 9, weight: .bold)).tracking(1.6)
                .foregroundStyle(SpotStyle.green)
            HStack {
                Text(title).font(.system(size: 21, weight: .semibold)).foregroundStyle(SpotStyle.ink)
                Spacer()
                if let action {
                    Text(action).font(.system(size: 12, weight: .semibold)).foregroundStyle(SpotStyle.green)
                }
            }
        }
    }
}
