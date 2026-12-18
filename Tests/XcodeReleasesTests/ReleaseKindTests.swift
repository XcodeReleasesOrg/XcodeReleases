import Testing
@testable import XcodeReleases

@Suite("Release kinds")
struct ReleaseKindTests {

    @Test("Decodes each kind in the fixtures")
    func fixtureKinds() throws {
        let kinds = try decodedSample().map(\.releaseKind)
        #expect(kinds[Fixtures.Index.current] == .release)
        #expect(kinds[Fixtures.Index.releaseCandidate] == .releaseCandidate(1))
        #expect(kinds[Fixtures.Index.beta] == .beta(4))
        #expect(kinds[Fixtures.Index.gm] == .gm)
        #expect(kinds[Fixtures.Index.gmSeed] == .gmSeed(1))
        #expect(kinds[Fixtures.Index.developerPreview] == .developerPreview(2))
    }

    struct Expectation: Sendable, CustomTestStringConvertible {
        var name: String
        var isReleased: Bool
        var isReleaseCandidate: Bool
        var isBeta: Bool
        var testDescription: String { name }
    }

    @Test("Classifies each kind", arguments: [
        Expectation(name: "release", isReleased: true, isReleaseCandidate: false, isBeta: false),
        Expectation(name: "gm", isReleased: true, isReleaseCandidate: false, isBeta: false),
        Expectation(name: "rc", isReleased: false, isReleaseCandidate: true, isBeta: false),
        Expectation(name: "gmSeed", isReleased: false, isReleaseCandidate: true, isBeta: false),
        Expectation(name: "beta", isReleased: false, isReleaseCandidate: false, isBeta: true),
        Expectation(name: "dp", isReleased: false, isReleaseCandidate: false, isBeta: true),
    ])
    func classification(_ expected: Expectation) {
        let kind = ReleaseKind(name: ReleaseKind.Name(rawValue: expected.name))
        #expect(kind.isReleased == expected.isReleased)
        #expect(kind.isPrerelease == !expected.isReleased)
        #expect(kind.isReleaseCandidate == expected.isReleaseCandidate)
        #expect(kind.isBeta == expected.isBeta)
        #expect(kind.name.isUnknown == false)
    }

    @Test("Treats an unknown kind as a pre-release of no known type")
    func unknownKind() {
        let kind = ReleaseKind(name: ReleaseKind.Name(rawValue: "alpha"))
        #expect(kind.name.isUnknown)
        #expect(kind.isReleased == false)
        #expect(kind.isPrerelease)
        #expect(kind.isReleaseCandidate == false)
        #expect(kind.isBeta == false)
    }

    @Test("Uses the API's names")
    func rawValues() {
        #expect(ReleaseKind.Name.release.rawValue == "release")
        #expect(ReleaseKind.Name.gm.rawValue == "gm")
        #expect(ReleaseKind.Name.releaseCandidate.rawValue == "rc")
        #expect(ReleaseKind.Name.gmSeed.rawValue == "gmSeed")
        #expect(ReleaseKind.Name.beta.rawValue == "beta")
        #expect(ReleaseKind.Name.developerPreview.rawValue == "dp")
    }

    @Test("Puts the number in numbered kinds only")
    func numbers() {
        #expect(ReleaseKind.release.number == nil)
        #expect(ReleaseKind.gm.number == nil)
        #expect(ReleaseKind.beta(5).number == 5)
        #expect(ReleaseKind.releaseCandidate(2).number == 2)
        #expect(ReleaseKind.gmSeed(4).number == 4)
        #expect(ReleaseKind.developerPreview(1).number == 1)
    }
}
