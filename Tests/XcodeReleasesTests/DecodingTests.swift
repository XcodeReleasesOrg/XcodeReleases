import Foundation
import Testing
@testable import XcodeReleases

@Suite("Decoding the API format")
struct DecodingTests {

    @Test("Decodes every fixture entry, in order")
    func decodesAllEntries() throws {
        let xcodes = try decodedSample()
        #expect(xcodes.count == 10)
        #expect(xcodes.map(\.version.build) == [
            "27C47", "27C47", "16C5032a", "9Q127n", "8C1002", "12A7403", "12A7403", "5B71f", "8G1165", "17F113",
        ])
    }

    @Test("Decodes a current release with all of its details")
    func currentRelease() throws {
        let xcode = try decodedSample(at: Fixtures.Index.current)

        #expect(xcode.name == "Xcode")
        #expect(xcode.version == Version(number: "27.3", build: "27C47"))
        #expect(xcode.releaseKind == .release)
        #expect(xcode.releaseDate == ReleaseDate(year: 2026, month: 12, day: 14))
        #expect(xcode.supportedOSRange.minimum == Version(number: "26.6"))
        #expect(xcode.supportedOSRange.maximum == nil)
        #expect(xcode.isCurrent)

        #expect(xcode.sdks?.map(\.platform) == [.macOS, .iOS, .watchOS, .tvOS, .visionOS])
        #expect(xcode.sdks?.first == .macOS(Version(number: "27.3", build: "26C57")))
        #expect(xcode.compilers == [
            .clang(Version(number: "21.0.0", build: "2100.5.3.3")),
            .swift(Version(number: "6.4.4", build: "6.4.4.3.6")),
        ])
    }

    @Test("Decodes download links with sizes, checksums and architectures")
    func downloadLinks() throws {
        let links = try #require(try decodedSample(at: Fixtures.Index.current).links)
        #expect(links.map(\.kind) == [.xcode, .xcode, .releaseNotes])

        let xip = links[0]
        #expect(xip.url == URL(string: "https://download.developer.apple.com/Developer_Tools/Xcode_27.3/Xcode_27.3.xip"))
        #expect(xip.architectures == [.arm64])
        #expect(xip.sizeInBytes == 2_072_504_600)
        #expect(xip.checksums == [.sha1: "fcff971a9c3737d807eca5d1ee96dca1606b2544"])

        let notes = links[2]
        #expect(notes.architectures == nil)
        #expect(notes.sizeInBytes == nil)
        #expect(notes.checksums == nil)
    }

    @Test("Decodes a universal download's architectures")
    func universalArchitectures() throws {
        let link = try #require(try decodedSample(at: Fixtures.Index.universal).links?.first)
        #expect(link.architectures == [.arm64, .x86_64])
    }

    @Test("Decodes simulator runtime links with their platforms")
    func simulatorRuntimes() throws {
        let links = try #require(try decodedSample(at: Fixtures.Index.simulatorRuntimes).links)
        let runtimes = links.filter { $0.kind.name == .simulatorRuntime }

        #expect(runtimes.map(\.kind) == [.simulatorRuntime(.iOS), .simulatorRuntime(.watchOS), .simulatorRuntime(.tvOS), .simulatorRuntime(.visionOS)])
        #expect(runtimes.first?.checksums?[.sha1] == "6acc1d48e85b22042f85cf63ef0f1e0ea4fdadc2")
        #expect(links.filter { $0.kind == .xcode }.allSatisfy { $0.kind.simulatorRuntimePlatform == nil })
    }

    @Test("Decodes versions that have only a build or only a number")
    func partialVersions() throws {
        let beta = try decodedSample(at: Fixtures.Index.beta)
        let sdk = try #require(beta.sdks?.first)
        #expect(sdk.version == Version(build: "17E170c"))
        #expect(sdk.version.number == nil)

        let older = try decodedSample(at: Fixtures.Index.numberOnlyCompiler)
        let llvm = try #require(older.compilers?.first)
        #expect(llvm == .llvm(Version(number: "3.9.0")))
        #expect(llvm.version.build == nil)
    }

    @Test("Leaves optional lists nil when they are missing")
    func missingOptionalLists() throws {
        let preview = try decodedSample(at: Fixtures.Index.developerPreview)
        #expect(preview.sdks == nil)
        #expect(preview.compilers == nil)
        #expect(preview.links == nil)
        #expect(preview.isCurrent == false)
    }

    @Test("Decodes early names like Xcode Tools")
    func xcodeTools() throws {
        let xcode = try decodedSample(at: Fixtures.Index.xcodeTools)
        #expect(xcode.name == "Xcode Tools")
        #expect(xcode.version == Version(number: "2.2.1", build: "8G1165"))
    }

    @Test("Decodes a maximum supported OS version when present")
    func versionRangeMaximum() throws {
        let range = try decode(VersionRange.self, #"{ "minimum": { "number": "14.0" }, "maximum": { "number": "15.2" } }"#)
        #expect(range == VersionRange(minimum: Version(number: "14.0"), maximum: Version(number: "15.2")))
    }

    @Test("Ignores keys it doesn't know")
    func unknownKeys() throws {
        let xcode = try decode(Xcode.self, minimalXcodeJSON(extra: #""somethingNew": { "nested": [1, 2, 3] }"#))
        #expect(xcode.version.build == "1A1")
    }

    @Test("Keeps values it doesn't know, like a new release kind or platform")
    func unknownValues() throws {
        let kind = try decode(ReleaseKind.self, #"{ "name": "alpha", "number": 3 }"#)
        #expect(kind.name.rawValue == "alpha")
        #expect(kind.name.isUnknown)
        #expect(kind.number == 3)

        let sdk = try decode(SDK.self, #"{ "platform": "carOS", "version": { "number": "1.0" } }"#)
        #expect(sdk.platform == Platform(rawValue: "carOS"))
    }

    @Test("Fails when a required key is missing", arguments: ["name", "version", "releaseKind", "releaseDate", "supportedOSRange"])
    func missingRequiredKey(key: String) throws {
        var object = try #require(try JSONSerialization.jsonObject(with: Data(minimalXcodeJSON().utf8)) as? [String: Any])
        object[key] = nil
        let data = try JSONSerialization.data(withJSONObject: object)
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Xcode.self, from: data)
        }
    }

    @Test("Fails when the top level isn't an array")
    func topLevelMustBeArray() {
        #expect(throws: DecodingError.self) {
            try decode(XcodeReleases.self, minimalXcodeJSON())
        }
    }

    @Test("Decodes an empty list")
    func emptyList() throws {
        #expect(try decode(XcodeReleases.self, "[]").xcodes.isEmpty)
    }
}
