import SwiftUI

@main
struct DualScreenApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var split: Double = 0.5

    var body: some View {
        VStack(spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Text("DualScreen")
                    .font(.largeTitle.bold())
                Text("2つのアプリをすばやく切り替えるランチャー")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            GeometryReader { geo in
                HStack(spacing: 8) {
                    appPanel(
                        title: "Roblox",
                        subtitle: "左側のアプリ",
                        symbol: "gamecontroller.fill",
                        color: .red,
                        url: "roblox://"
                    )
                    .frame(width: max(geo.size.width * split - 4, 90))

                    appPanel(
                        title: "YouTube",
                        subtitle: "右側のアプリ",
                        symbol: "play.rectangle.fill",
                        color: .red,
                        url: "youtube://"
                    )
                    .frame(maxWidth: .infinity)
                }
            }
            .frame(height: 300)

            VStack(alignment: .leading, spacing: 8) {
                Text("左右の幅を調整")
                    .font(.headline)
                Slider(value: $split, in: 0.3...0.7)
                HStack {
                    Text("左 \(Int(split * 100))%")
                    Spacer()
                    Text("右 \(100 - Int(split * 100))%")
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }

            Label("これは分割画面風のランチャーです", systemImage: "info.circle")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)

            Text("iOSでは通常のアプリから、RobloxとYouTubeを同時にこの画面内へ表示・操作することはできません。ボタンを押すと各アプリへ切り替わります。")
                .font(.footnote)
                .foregroundStyle(.secondary)

            Spacer()
        }
        .padding()
        .background(Color(uiColor: .systemGroupedBackground))
    }

    private func appPanel(
        title: String,
        subtitle: String,
        symbol: String,
        color: Color,
        url: String
    ) -> some View {
        VStack(spacing: 12) {
            Image(systemName: symbol)
                .font(.system(size: 34))
                .foregroundStyle(color)
            Text(title)
                .font(.title3.bold())
                .lineLimit(1)
                .minimumScaleFactor(0.7)
            Text(subtitle)
                .font(.caption)
                .foregroundStyle(.secondary)
            Spacer(minLength: 4)
            Button {
                if let link = URL(string: url) {
                    UIApplication.shared.open(link)
                }
            } label: {
                Text("アプリを開く")
                    .font(.subheadline.bold())
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 11)
                    .background(color)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .padding(12)
        .frame(maxHeight: .infinity)
        .background(Color(uiColor: .secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .overlay {
            RoundedRectangle(cornerRadius: 18)
                .stroke(Color.primary.opacity(0.08), lineWidth: 1)
        }
    }
}

