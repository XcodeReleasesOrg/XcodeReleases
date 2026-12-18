import Foundation
import Testing
import XcodeReleases

@Suite("Live")
struct LiveTests {
    
    @Test("All Xcodes decode successfully")
    func allXcodes() async throws {
        let (data, _) = try await URLSession.shared.data(from: XcodeReleases.allXcodesJSON)
        let releases = try JSONDecoder().decode(XcodeReleases.self, from: data)
        #expect(releases.xcodes.count > 450)
    }
    
    @Test("Released Xcodes decode successfully")
    func releasedXcodes() async throws {
        let (data, _) = try await URLSession.shared.data(from: XcodeReleases.releasedXcodesJSON)
        let releases = try JSONDecoder().decode(XcodeReleases.self, from: data)
        #expect(releases.xcodes.count > 150)
    }
    
    @Test("Current Xcodes decode successfully")
    func currentXcodes() async throws {
        let (data, _) = try await URLSession.shared.data(from: XcodeReleases.currentXcodesJSON)
        let releases = try JSONDecoder().decode(XcodeReleases.self, from: data)
        #expect(releases.xcodes.count > 0 && releases.xcodes.count < 5)
    }
    
}
