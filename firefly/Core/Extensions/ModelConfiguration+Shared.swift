import Foundation
import SwiftData

extension ModelConfiguration {
    /// Shared model configuration for the main Firefly database
    static func fireflyDatabase(isPrivate: Bool = false) -> ModelConfiguration {
        if isPrivate {
            return ModelConfiguration(isStoredInMemoryOnly: true)
        } else {
            return ModelConfiguration(
                "FireflyData",
                schema: Schema([TabContainer.self, History.self, Download.self]),
                url: URL.applicationSupportDirectory.appending(path: "Firefly/FireflyData.sqlite")
            )
        }
    }

    /// Creates a ModelContainer using the standard Firefly database configuration
    static func createFireflyContainer(isPrivate: Bool = false) throws -> ModelContainer {
        return try ModelContainer(
            for: TabContainer.self, History.self, Download.self,
            configurations: fireflyDatabase(isPrivate: isPrivate)
        )
    }
}
