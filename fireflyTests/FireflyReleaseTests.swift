import Testing
@testable import Firefly

struct FireflyReleaseTests {
    @Test func selectsNewestStableDMG() {
        let releases = [
            FireflyRelease(tagName: "v0.2.9", draft: false, prerelease: false, assets: [.init(name: "Firefly.dmg")]),
            FireflyRelease(tagName: "v0.2.17", draft: false, prerelease: false, assets: [.init(name: "Firefly.dmg")]),
            FireflyRelease(tagName: "v0.3.0", draft: false, prerelease: true, assets: [.init(name: "Firefly.dmg")]),
            FireflyRelease(tagName: "v1.0.0", draft: false, prerelease: false, assets: []),
        ]
        #expect(FireflyRelease.latest(in: releases, after: "0.2.16")?.tagName == "v0.2.17")
        #expect(FireflyRelease.latest(in: releases, after: "0.2.17") == nil)
    }
}
