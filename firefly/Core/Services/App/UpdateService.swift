import AppKit
import Foundation
import SwiftUI

struct FireflyRelease: Decodable {
    struct Asset: Decodable {
        let name: String
    }

    let tagName: String
    let draft: Bool
    let prerelease: Bool
    let assets: [Asset]

    enum CodingKeys: String, CodingKey {
        case tagName = "tag_name"
        case draft, prerelease, assets
    }

    var version: [Int]? {
        Self.versionComponents(tagName)
    }

    static func versionComponents(_ value: String) -> [Int]? {
        let tag = value.hasPrefix("v") ? String(value.dropFirst()) : value
        let parts = tag.split(separator: ".", omittingEmptySubsequences: false)
        guard parts.count == 3 else { return nil }
        let numbers = parts.compactMap { Int($0) }
        guard numbers.count == 3, numbers.allSatisfy({ $0 >= 0 }) else { return nil }
        return numbers
    }

    static func latest(in releases: [Self], after current: String) -> Self? {
        guard let installed = versionComponents(current) else { return nil }
        return releases.filter {
            !$0.draft && !$0.prerelease && ($0.version.map { installed.lexicographicallyPrecedes($0) } ?? false)
                && $0.assets.contains {
                    $0.name.lowercased().hasPrefix("firefly") && $0.name.lowercased().hasSuffix(".dmg")
                }
        }.max { ($0.version ?? []).lexicographicallyPrecedes($1.version ?? []) }
    }
}

final class UpdateService: ObservableObject {
    static let shared = UpdateService()
    @Published private(set) var isCheckingForUpdates = false
    @Published private(set) var updateAvailable = false
    @Published private(set) var lastCheckResult: String?
    @Published private(set) var lastCheckDate: Date?

    private var didCheckOnLaunch = false

    func checkForUpdatesInBackground() {
        guard !didCheckOnLaunch else { return }
        didCheckOnLaunch = true
        checkForUpdates()
    }

    func checkForUpdates() {
        guard !isCheckingForUpdates else { return }
        isCheckingForUpdates = true
        lastCheckResult = "Checking for updates..."

        Task { @MainActor in
            defer {
                isCheckingForUpdates = false
                lastCheckDate = Date()
            }
            do {
                guard let url = URL(string: "https://api.github.com/repos/hopeugetherpes/firefly/releases")
                else { return }
                var request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 15)
                request.setValue("application/vnd.github+json", forHTTPHeaderField: "Accept")
                let session = URLSession(configuration: .ephemeral)
                defer { session.finishTasksAndInvalidate() }
                let (data, response) = try await session.data(for: request)
                guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
                    throw URLError(.badServerResponse)
                }
                let releases = try JSONDecoder().decode([FireflyRelease].self, from: data)
                let current = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? ""
                guard let release = FireflyRelease.latest(in: releases, after: current),
                      let page =
                      URL(string: "https://github.com/hopeugetherpes/Firefly/releases/tag/\(release.tagName)")
                else {
                    updateAvailable = false
                    lastCheckResult = "No newer stable Firefly release found."
                    return
                }
                updateAvailable = true
                lastCheckResult = "Update available: \(release.tagName)"
                let alert = NSAlert()
                alert.messageText = "Firefly update available"
                alert.informativeText = "Version \(release.tagName) is available. Open the official release page to download it?"
                alert.addButton(withTitle: "Open Release")
                alert.addButton(withTitle: "Later")
                if alert.runModal() == .alertFirstButtonReturn {
                    NSWorkspace.shared.open(page)
                }
            } catch {
                lastCheckResult = "Unable to check for updates. Try again when online."
            }
        }
    }
}
