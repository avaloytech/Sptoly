import SwiftUI

enum SpotCategory: String, CaseIterable, Identifiable {
    case study = "Study Spots"
    case coffee = "Coffee Shops"
    case library = "Libraries"
    case food = "Restaurants"
    case budget = "Budget Finds"
    case outdoors = "Parks & Outdoors"
    var id: String { rawValue }
    var icon: String {
        switch self {
        case .study:
            return "laptopcomputer"
        case .coffee:
            return "cup.and.saucer.fill"
        case .library:
            return "books.vertical.fill"
        case .food:
            return "fork.knife"
        case .budget:
            return "tag.fill"
        case .outdoors:
            return "leaf.fill"
        }
    }
    var tint: Color {
        switch self {
        case .study:
            return Color(red: 0.28, green: 0.48, blue: 0.39)
        case .coffee:
            return Color(red: 0.72, green: 0.42, blue: 0.27)
        case .library:
            return Color(red: 0.46, green: 0.43, blue: 0.66)
        case .food:
            return Color(red: 0.81, green: 0.52, blue: 0.25)
        case .budget:
            return Color(red: 0.36, green: 0.56, blue: 0.49)
        case .outdoors:
            return Color(red: 0.34, green: 0.58, blue: 0.42)
        }
    }
}
struct Place: Identifiable, Hashable {
    let id: Int
    let name: String
    let category: SpotCategory
    let description: String
    let location: String
    let rating: Double
    let hours: String
    let tags: [String]
    let symbol: String
    let colors: [Color]
    static let samples: [Place] = [
        .init(
            id: 1, name: "The Reading Room", category: .study,
            description:
                "A calm, light-filled hideaway with generous desk space, reliable Wi-Fi and the kind of quiet that makes deep work feel easy.",
            location: "Brooklyn, NY", rating: 4.9, hours: "8:00 AM – 11:00 PM",
            tags: ["Free Wi-Fi", "Quiet", "Power outlets"], symbol: "books.vertical.fill",
            colors: [
                Color(red: 0.77, green: 0.68, blue: 0.52), Color(red: 0.37, green: 0.49, blue: 0.39),
            ]),
        .init(
            id: 2, name: "Sonder Coffee", category: .coffee,
            description:
                "Thoughtful coffee, sunlit corners and a friendly hum. Grab a window seat for a study session or a slow catch-up.",
            location: "Silver Lake, Los Angeles, CA", rating: 4.8, hours: "7:30 AM – 12:00 AM",
            tags: ["Free Wi-Fi", "Outdoor Seating", "Late Night"], symbol: "cup.and.saucer.fill",
            colors: [
                Color(red: 0.79, green: 0.55, blue: 0.38), Color(red: 0.36, green: 0.28, blue: 0.24),
            ]),
        .init(
            id: 3, name: "City Public Library", category: .library,
            description:
                "A landmark library with quiet reading halls, historic architecture and an expansive collection open to everyone.",
            location: "Logan Square, Chicago, IL", rating: 4.7, hours: "9:00 AM – 8:00 PM",
            tags: ["Free", "Quiet", "Study rooms"], symbol: "building.columns.fill",
            colors: [
                Color(red: 0.64, green: 0.57, blue: 0.43), Color(red: 0.30, green: 0.38, blue: 0.34),
            ]),
        .init(
            id: 4, name: "Neighborhood Cafe", category: .budget,
            description:
                "A cheerful neighborhood cafe with fresh pastries, quick bites and student-friendly prices.",
            location: "Capitol Hill, Seattle, WA", rating: 4.6, hours: "6:00 AM – 1:00 AM",
            tags: ["Budget-Friendly", "Late Night", "Outdoor Seating"], symbol: "mug.fill",
            colors: [
                Color(red: 0.82, green: 0.62, blue: 0.39), Color(red: 0.54, green: 0.33, blue: 0.20),
            ]),
        .init(
            id: 5, name: "Garden City Park", category: .outdoors,
            description:
                "A leafy escape for an afternoon walk, a picnic with friends or a little fresh-air reset between classes.",
            location: "Mission District, San Francisco, CA", rating: 4.5, hours: "6:00 AM – 10:00 PM",
            tags: ["Free", "Outdoor Seating", "Quiet"], symbol: "tree.fill",
            colors: [
                Color(red: 0.47, green: 0.66, blue: 0.46), Color(red: 0.24, green: 0.45, blue: 0.34),
            ]),
        .init(
            id: 6, name: "Brew & Bloom", category: .coffee,
            description:
                "A botanical cafe pouring smooth espresso beside a courtyard filled with plants and soft afternoon light.",
            location: "East Austin, Austin, TX", rating: 4.7, hours: "8:00 AM – 11:00 PM",
            tags: ["Free Wi-Fi", "Outdoor Seating"], symbol: "camera.macro",
            colors: [
                Color(red: 0.73, green: 0.68, blue: 0.49), Color(red: 0.32, green: 0.50, blue: 0.39),
            ]),
        .init(
            id: 7, name: "Cornerstone Workspace", category: .study,
            description:
                "A relaxed, pay-by-the-hour workspace with fast internet, comfortable chairs and plenty of charging points.",
            location: "Cambridge, MA", rating: 4.8, hours: "9:00 AM – 10:00 PM",
            tags: ["Free Wi-Fi", "Quiet", "Power outlets"], symbol: "laptopcomputer",
            colors: [
                Color(red: 0.56, green: 0.65, blue: 0.66), Color(red: 0.30, green: 0.42, blue: 0.48),
            ]),
        .init(
            id: 8, name: "Kitab Ghar", category: .library,
            description:
                "An intimate independent bookshop and reading nook with a welcoming community feel and shelves to get lost in.",
            location: "Portland, OR", rating: 4.6, hours: "10:00 AM – 9:00 PM",
            tags: ["Quiet", "Free Wi-Fi"], symbol: "books.vertical.fill",
            colors: [
                Color(red: 0.70, green: 0.52, blue: 0.39), Color(red: 0.43, green: 0.33, blue: 0.28),
            ]),
        .init(
            id: 9, name: "Corner Kitchen", category: .food,
            description:
                "Freshly made sandwiches, hearty bowls and generous portions make this a reliable lunch favorite.",
            location: "Nashville, TN", rating: 4.5, hours: "11:00 AM – 11:30 PM",
            tags: ["Budget-Friendly", "Late Night"], symbol: "fork.knife",
            colors: [
                Color(red: 0.79, green: 0.52, blue: 0.32), Color(red: 0.51, green: 0.30, blue: 0.22),
            ]),
        .init(
            id: 10, name: "Canal View Walk", category: .outdoors,
            description:
                "A breezy waterfront path that locals love for sunrise walks, cycling and golden-hour sunsets.",
            location: "Washington, DC", rating: 4.4, hours: "Open 24 hours",
            tags: ["Free", "Outdoor Seating"], symbol: "water.waves",
            colors: [
                Color(red: 0.47, green: 0.67, blue: 0.68), Color(red: 0.27, green: 0.48, blue: 0.45),
            ]),
        .init(
            id: 11, name: "Common Ground", category: .study,
            description:
                "A community-minded cafe designed for getting things done, with shared tables, good coffee and friendly staff.",
            location: "Denver, CO", rating: 4.7, hours: "8:00 AM – 10:00 PM",
            tags: ["Free Wi-Fi", "Quiet", "Power outlets"], symbol: "laptopcomputer",
            colors: [
                Color(red: 0.64, green: 0.59, blue: 0.48), Color(red: 0.34, green: 0.43, blue: 0.41),
            ]),
        .init(
            id: 12, name: "Sunday Table", category: .food,
            description:
                "Seasonal comfort food, warm service and a shaded terrace make every meal here feel like a little occasion.",
            location: "Miami, FL", rating: 4.8, hours: "12:00 PM – 11:00 PM",
            tags: ["Outdoor Seating", "Free Wi-Fi"], symbol: "fork.knife",
            colors: [
                Color(red: 0.81, green: 0.65, blue: 0.45), Color(red: 0.42, green: 0.43, blue: 0.31),
            ]),
        .init(
            id: 13, name: "Bean There", category: .coffee,
            description:
                "A compact specialty coffee bar for perfectly pulled espresso, quick mornings and friendly familiar faces.",
            location: "Queens, NY", rating: 4.6, hours: "7:00 AM – 9:00 PM",
            tags: ["Free Wi-Fi", "Budget-Friendly"], symbol: "cup.and.saucer.fill",
            colors: [
                Color(red: 0.72, green: 0.51, blue: 0.37), Color(red: 0.42, green: 0.30, blue: 0.25),
            ]),
        .init(
            id: 14, name: "Neighborhood Library", category: .library,
            description:
                "A quiet public reading space with welcoming staff, broad tables and a peaceful garden just outside.",
            location: "Madison, WI", rating: 4.5, hours: "9:00 AM – 7:00 PM",
            tags: ["Free", "Quiet", "Study rooms"], symbol: "building.columns.fill",
            colors: [
                Color(red: 0.65, green: 0.65, blue: 0.51), Color(red: 0.40, green: 0.48, blue: 0.39),
            ]),
        .init(
            id: 15, name: "Pocket Bites", category: .budget,
            description:
                "Quick, satisfying street-style snacks and cold drinks that are kind to your wallet and big on flavor.",
            location: "Philadelphia, PA", rating: 4.4, hours: "12:00 PM – 12:00 AM",
            tags: ["Budget-Friendly", "Late Night"], symbol: "takeoutbag.and.cup.and.straw.fill",
            colors: [
                Color(red: 0.82, green: 0.58, blue: 0.37), Color(red: 0.55, green: 0.35, blue: 0.25),
            ]),
        .init(
            id: 16, name: "Riverside Park", category: .outdoors,
            description:
                "Wide lawns, shaded paths and a lakeside breeze make this one of the city's favorite outdoor resets.",
            location: "Minneapolis, MN", rating: 4.7, hours: "5:00 AM – 10:00 PM",
            tags: ["Free", "Outdoor Seating"], symbol: "leaf.fill",
            colors: [
                Color(red: 0.48, green: 0.66, blue: 0.42), Color(red: 0.26, green: 0.44, blue: 0.32),
            ]),
        .init(
            id: 17, name: "The Study Nook", category: .study,
            description:
                "A cozy, student-first study lounge with quiet zones, strong Wi-Fi and excellent tea refills.",
            location: "Boulder, CO", rating: 4.8, hours: "9:00 AM – 1:00 AM",
            tags: ["Free Wi-Fi", "Quiet", "Late Night"], symbol: "pencil.and.outline",
            colors: [
                Color(red: 0.68, green: 0.61, blue: 0.48), Color(red: 0.38, green: 0.43, blue: 0.35),
            ]),
        .init(
            id: 18, name: "Olive & Thyme", category: .food,
            description:
                "A bright little kitchen serving Mediterranean-inspired bowls, wraps and fresh juices in a relaxed setting.",
            location: "San Diego, CA", rating: 4.7, hours: "12:00 PM – 10:30 PM",
            tags: ["Outdoor Seating", "Free Wi-Fi"], symbol: "leaf.fill",
            colors: [
                Color(red: 0.72, green: 0.68, blue: 0.48), Color(red: 0.42, green: 0.48, blue: 0.34),
            ]),
    ]
}
