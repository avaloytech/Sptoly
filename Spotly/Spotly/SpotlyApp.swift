import SwiftUI
import SwiftData

@MainActor
@main
struct SpotlyApp: App {
    @State private var container: ModelContainer
    @State private var store: SpotlyStore

    init() {
        let newContainer: ModelContainer
        do {
            newContainer = try ModelContainer(for: PlaceRecord.self)
        } catch {
            fatalError("Spotly could not open its local place database: \(error)")
        }

        _container = State(initialValue: newContainer)
        _store = State(initialValue: SpotlyStore(context: newContainer.mainContext))
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(store)
                .modelContainer(container)
        }
    }
}
