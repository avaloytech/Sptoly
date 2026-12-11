import SwiftUI

struct CategoryTile: View {
    let category: SpotCategory
    let count: Int
    var body: some View {
        VStack(alignment: .leading, spacing: 13) {
            Image(systemName: category.icon).font(.system(size: 17, weight: .semibold)).foregroundStyle(
                category.tint
            ).frame(width: 38, height: 38).background(
                category.tint.opacity(0.11), in: RoundedRectangle(cornerRadius: 12))
            VStack(alignment: .leading, spacing: 4) {
                Text(category.rawValue).font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(SpotStyle.ink).lineLimit(1)
                Text("\(count) places").font(.system(size: 10)).foregroundStyle(SpotStyle.muted)
            }
        }.padding(13).frame(width: 127, height: 111, alignment: .leading).background(
            .white, in: RoundedRectangle(cornerRadius: 17)
        ).overlay(RoundedRectangle(cornerRadius: 17).stroke(.black.opacity(0.035), lineWidth: 1))
    }
}
