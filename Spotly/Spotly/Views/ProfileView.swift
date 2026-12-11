import SwiftUI

struct ProfileView: View {
    @Environment(SpotlyStore.self) private var store

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("A little about you")
                        .font(.system(size: 31, weight: .regular))
                        .foregroundStyle(SpotStyle.ink)

                    Text("Your neighborhood, your pace.")
                        .font(.system(size: 14))
                        .foregroundStyle(SpotStyle.muted)
                }
                .padding(.top, 14)

                HStack(spacing: 15) {
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 48))
                        .foregroundStyle(SpotStyle.green)

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Local Explorer")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(SpotStyle.ink)

                        Text("Finding the good corners of the USA")
                            .font(.system(size: 12))
                            .foregroundStyle(SpotStyle.muted)
                    }
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.white, in: RoundedRectangle(cornerRadius: 19))

                HStack(spacing: 12) {
                    Image(systemName: "bookmark.fill")
                        .foregroundStyle(SpotStyle.green)

                    VStack(alignment: .leading, spacing: 3) {
                        Text("Your saved spots")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(SpotStyle.ink)

                        Text("\(store.places.filter(\.isSaved).count) places bookmarked")
                            .font(.system(size: 12))
                            .foregroundStyle(SpotStyle.muted)
                    }

                    Spacer()

                    Image(systemName: "chevron.right")
                        .foregroundStyle(SpotStyle.muted)
                }
                .padding(16)
                .background(.white, in: RoundedRectangle(cornerRadius: 17))

                HStack(spacing: 8) {
                    Image(systemName: "heart.fill")
                        .foregroundStyle(Color(red: 0.77, green: 0.42, blue: 0.35))

                    Text("Made for curious people and small adventures.")
                        .font(.system(size: 13))
                        .foregroundStyle(SpotStyle.muted)
                }
                .padding(.vertical, 8)
            }
            .padding(.horizontal, 20)
        }
        .background(SpotStyle.paper.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
    }
}
