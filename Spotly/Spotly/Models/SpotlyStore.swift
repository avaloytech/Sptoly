import Observation
import SwiftData
import SwiftUI
import UIKit

@Model
final class PlaceRecord {
    @Attribute(.unique) var id: Int
    var name: String
    var categoryName: String
    var placeDescription: String
    var location: String
    var rating: Double
    var hours: String
    var tagsData: Data
    var symbol: String
    var colorsData: Data
    var isSaved: Bool

    init(place: Place) {
        id = place.id
        name = place.name
        categoryName = place.category.rawValue
        placeDescription = place.description
        location = place.location
        rating = place.rating
        hours = place.hours
        tagsData = (try? JSONEncoder().encode(place.tags)) ?? Data()
        symbol = place.symbol

        let storedColors = place.colors.map { color in
            var red: CGFloat = 0
            var green: CGFloat = 0
            var blue: CGFloat = 0
            UIColor(color).getRed(&red, green: &green, blue: &blue, alpha: nil)
            return StoredColor(red: Double(red), green: Double(green), blue: Double(blue))
        }
        colorsData = (try? JSONEncoder().encode(storedColors)) ?? Data()
        isSaved = false
    }

    var place: Place {
        let category = SpotCategory.allCases.first { $0.rawValue == categoryName } ?? .study
        let tags = (try? JSONDecoder().decode([String].self, from: tagsData)) ?? []
        let storedColors = (try? JSONDecoder().decode([StoredColor].self, from: colorsData)) ?? []
        let colors = storedColors.map {
            Color(red: $0.red, green: $0.green, blue: $0.blue)
        }

        return Place(
            id: id,
            name: name,
            category: category,
            description: placeDescription,
            location: location,
            rating: rating,
            hours: hours,
            tags: tags,
            symbol: symbol,
            colors: colors.isEmpty ? [category.tint, category.tint.opacity(0.7)] : colors
        )
    }
}

private struct StoredColor: Codable {
    let red: Double
    let green: Double
    let blue: Double
}

@Observable
@MainActor
final class SpotlyStore {
    private let context: ModelContext
    private(set) var places: [PlaceRecord] = []
    private(set) var errorMessage: String?

    init(context: ModelContext) {
        self.context = context
        loadPlaces()

        if places.isEmpty {
            for place in Place.samples {
                context.insert(PlaceRecord(place: place))
            }
            saveChanges()
        }
    }

    func toggleSaved(_ placeID: Int) {
        guard let place = places.first(where: { $0.id == placeID }) else { return }
        place.isSaved.toggle()
        saveChanges()
    }

    func isSaved(_ placeID: Int) -> Bool {
        places.first(where: { $0.id == placeID })?.isSaved ?? false
    }

    func clearError() {
        errorMessage = nil
    }

    func filteredPlaces(
        searchText: String = "",
        selectedTags: Set<String> = [],
        category: SpotCategory? = nil
    ) -> [PlaceRecord] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)

        return places.filter { record in
            let place = record.place
            let matchesCategory = category == nil || place.category == category
            let matchesSearch = query.isEmpty
                || place.name.localizedCaseInsensitiveContains(query)
                || place.description.localizedCaseInsensitiveContains(query)
                || place.location.localizedCaseInsensitiveContains(query)
                || place.category.rawValue.localizedCaseInsensitiveContains(query)
                || place.tags.contains { $0.localizedCaseInsensitiveContains(query) }
            let matchesTags = selectedTags.isEmpty
                || selectedTags.allSatisfy { place.tags.contains($0) }

            return matchesCategory && matchesSearch && matchesTags
        }
    }

    private func loadPlaces() {
        let request = FetchDescriptor<PlaceRecord>(sortBy: [SortDescriptor(\.id)])
        places = (try? context.fetch(request)) ?? []
    }

    private func saveChanges() {
        do {
            try context.save()
            errorMessage = nil
        } catch {
            errorMessage = "Your changes could not be saved. Please try again."
        }
        loadPlaces()
    }
}
