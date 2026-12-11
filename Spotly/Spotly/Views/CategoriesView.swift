import SwiftUI

struct CategoriesView: View {
    @Environment(SpotlyStore.self) private var store

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 23) {
                    VStack(alignment: .leading, spacing: 7) {
                        Text("Find your kind of place")
                            .font(.system(size: 31, weight: .regular))
                            .foregroundStyle(SpotStyle.ink)
                        Text("Curated corners for every kind of day.")
                            .font(.system(size: 14))
                            .foregroundStyle(SpotStyle.muted)
                    }
                    .padding(.top, 14)

                    ForEach(SpotCategory.allCases) { category in
                        let records = store.filteredPlaces(category: category)
                        if !records.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                HStack(spacing: 9) {
                                    Image(systemName: category.icon).foregroundStyle(category.tint)
                                    Text(category.rawValue)
                                        .font(.system(size: 21, weight: .semibold))
                                        .foregroundStyle(SpotStyle.ink)
                                    Spacer()
                                    Text("\(records.count)")
                                        .font(.system(size: 12, weight: .semibold))
                                        .foregroundStyle(SpotStyle.muted)
                                }

                                ForEach(records) { record in
                                    NavigationLink(destination: PlaceDetailView(place: record.place)) {
                                        PlaceRow(place: record.place, isSaved: record.isSaved)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .padding(.top, 3)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 28)
            }
            .background(SpotStyle.paper.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}
