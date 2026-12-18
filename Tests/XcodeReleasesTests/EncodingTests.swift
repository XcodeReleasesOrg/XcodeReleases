import Foundation
import Testing
@testable import XcodeReleases

@Suite("Encoding")
struct EncodingTests {

    private func makeXcode(sdks: [SDK]? = nil, compilers: [Compiler]? = nil, links: [Link]? = nil, isCurrent: Bool = false) -> Xcode {
        Xcode(name: "Xcode",
              version: Version(number: "1.0", build: "1A1"),
              releaseKind: .beta(2),
              releaseDate: ReleaseDate(year: 2024, month: 1, day: 2),
              supportedOSRange: VersionRange(minimum: Version(number: "14.0"), maximum: nil),
              sdks: sdks, compilers: compilers, links: links, isCurrent: isCurrent)
    }

    @Test("Round-trips every fixture entry unchanged")
    func roundTrip() throws {
        let original = try JSONDecoder().decode(XcodeReleases.self, from: Fixtures.sampleData)
        let encoded = try JSONEncoder().encode(original)
        let decoded = try JSONDecoder().decode(XcodeReleases.self, from: encoded)
        #expect(decoded.xcodes == original.xcodes)
    }

    @Test("Re-encodes the fixtures to the same JSON")
    func sameJSON() throws {
        let original = try JSONSerialization.jsonObject(with: Fixtures.sampleData) as? NSArray
        let releases = try JSONDecoder().decode(XcodeReleases.self, from: Fixtures.sampleData)
        let reencoded = try jsonObject(releases) as? NSArray
        #expect(reencoded == original)
    }

    @Test("Leaves out empty or missing lists")
    func omitsEmptyLists() throws {
        for xcode in [makeXcode(), makeXcode(sdks: [], compilers: [], links: [])] {
            let object = try #require(try jsonObject(xcode) as? [String: Any])
            #expect(object["sdks"] == nil)
            #expect(object["compilers"] == nil)
            #expect(object["links"] == nil)
        }
    }

    @Test("Writes isCurrent only when it is true")
    func isCurrent() throws {
        let notCurrent = try #require(try jsonObject(makeXcode(isCurrent: false)) as? [String: Any])
        #expect(notCurrent["isCurrent"] == nil)

        let current = try #require(try jsonObject(makeXcode(isCurrent: true)) as? [String: Any])
        #expect(current["isCurrent"] as? Bool == true)
    }

    @Test("Writes checksums as an object keyed by checksum name")
    func checksumsAsObject() throws {
        let link = Link(url: URL(string: "https://example.com/Xcode.xip")!,
                        architectures: [.arm64],
                        sizeInBytes: 42,
                        checksums: [.sha1: "abc123"],
                        kind: .xcode)
        let object = try #require(try jsonObject(link) as? [String: Any])
        #expect(object["checksums"] as? [String: String] == ["sha1": "abc123"])
        #expect(object["architectures"] as? [String] == ["arm64"])
        #expect(object["sizeInBytes"] as? Int == 42)
    }

    @Test("Writes a link kind's platform only for simulator runtimes")
    func linkKindPlatform() throws {
        #expect(try jsonObject(LinkKind.xcode) as? [String: String] == ["name": "Xcode"])
        #expect(try jsonObject(LinkKind.releaseNotes) as? [String: String] == ["name": "Release Notes"])
        #expect(try jsonObject(LinkKind.simulatorRuntime(.iOS)) as? [String: String] == ["name": "Simulator Runtime", "platform": "iOS"])
    }

    @Test("Writes string-backed values as plain strings")
    func stringTypes() throws {
        #expect(try jsonObject(Platform.visionOS) as? String == "visionOS")
        #expect(try jsonObject(Architecture.x86_64) as? String == "x86_64")
        #expect(try jsonObject(Compiler.Name.llvm_gcc) as? String == "llvm_gcc")
        #expect(try jsonObject(ReleaseKind.Name.developerPreview) as? String == "dp")
        #expect(try jsonObject(Checksum.sha1) as? String == "sha1")
    }

    @Test("Writes a release kind's number only when it has one")
    func releaseKindNumber() throws {
        let release = try #require(try jsonObject(ReleaseKind.release) as? [String: Any])
        #expect(release["name"] as? String == "release")
        #expect(release["number"] == nil)

        let beta = try #require(try jsonObject(ReleaseKind.beta(3)) as? [String: Any])
        #expect(beta["name"] as? String == "beta")
        #expect(beta["number"] as? Int == 3)
    }
}
