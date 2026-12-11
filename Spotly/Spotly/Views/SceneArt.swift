import SwiftUI

struct SceneArt: View {
    let place: Place
    var body: some View {
        GeometryReader { geo in
            ZStack {
                LinearGradient(colors: place.colors, startPoint: .topLeading, endPoint: .bottomTrailing)
                Circle().fill(.white.opacity(0.14)).frame(width: geo.size.width * 0.62).offset(
                    x: geo.size.width * 0.36, y: -geo.size.height * 0.32)
                Circle().fill(.black.opacity(0.08)).frame(width: geo.size.width * 0.72).offset(
                    x: -geo.size.width * 0.36, y: geo.size.height * 0.46)
                Image(systemName: place.symbol).font(
                    .system(size: min(geo.size.width, geo.size.height) * 0.32, weight: .light)
                ).foregroundStyle(.white.opacity(0.75)).shadow(color: .black.opacity(0.1), radius: 10, y: 5)
            }.frame(width: geo.size.width, height: geo.size.height).clipped()
        }
    }
}
