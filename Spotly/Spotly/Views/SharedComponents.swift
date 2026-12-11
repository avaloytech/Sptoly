import SwiftUI

struct InfoTile: View {
    let symbol: String
    let title: String
    let value: String
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label(title, systemImage: symbol).font(.system(size: 9, weight: .bold)).tracking(1)
                .foregroundStyle(SpotStyle.green)
            Text(value).font(.system(size: 12, weight: .medium)).foregroundStyle(SpotStyle.ink).lineLimit(
                1)
        }.padding(14).frame(maxWidth: .infinity, alignment: .leading).background(
            .white, in: RoundedRectangle(cornerRadius: 16))
    }
}
struct EmptyState: View {
    let symbol: String
    let title: String
    let message: String
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: symbol).font(.system(size: 26, weight: .light)).foregroundStyle(
                SpotStyle.green
            ).frame(width: 64, height: 64).background(SpotStyle.green.opacity(0.09), in: Circle())
            Text(title).font(.system(size: 21, weight: .semibold)).foregroundStyle(
                SpotStyle.ink)
            Text(message).font(.system(size: 13)).foregroundStyle(SpotStyle.muted).multilineTextAlignment(
                .center
            ).frame(maxWidth: 260)
        }.frame(maxWidth: .infinity).padding(28).background(
            .white, in: RoundedRectangle(cornerRadius: 22))
    }
}
