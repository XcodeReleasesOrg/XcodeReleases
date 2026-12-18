import Foundation
import Testing
@testable import XcodeReleases

@Suite("Endpoints and convenience constructors")
struct ConvenienceTests {

    @Test("Points at the version 1 JSON endpoints")
    func endpointURLs() {
        #expect(XcodeReleases.allXcodesJSON.absoluteString == "https://xcodereleases.com/api/1/all.json")
        #expect(XcodeReleases.releasedXcodesJSON.absoluteString == "https://xcodereleases.com/api/1/released.json")
        #expect(XcodeReleases.currentXcodesJSON.absoluteString == "https://xcodereleases.com/api/1/current.json")
    }

    @Test("Builds SDKs for each platform")
    func sdkConstructors() {
        let version = Version(number: "1.0", build: "1A1")
        #expect(SDK.macOS(version).platform == .macOS)
        #expect(SDK.iOS(version).platform == .iOS)
        #expect(SDK.watchOS(version).platform == .watchOS)
        #expect(SDK.tvOS(version).platform == .tvOS)
        #expect(SDK.visionOS(version).platform == .visionOS)
        #expect(SDK.iOS(version).version == version)
        #expect(SDK.iOS(version).deploymentRange == nil)
    }

    @Test("Builds compilers by name")
    func compilerConstructors() {
        let version = Version(number: "1.0")
        #expect(Compiler.gcc(version).name.rawValue == "gcc")
        #expect(Compiler.llvm_gcc(version).name.rawValue == "llvm_gcc")
        #expect(Compiler.llvm(version).name.rawValue == "llvm")
        #expect(Compiler.clang(version).name.rawValue == "clang")
        #expect(Compiler.swift(version).name.rawValue == "swift")
    }

    @Test("Builds versions with a number, a build or both")
    func versionInitializers() {
        #expect(Version(number: "1.0").build == nil)
        #expect(Version(build: "1A1").number == nil)
        #expect(Version(number: "1.0", build: nil) == Version(number: "1.0"))
        #expect(Version(number: nil, build: "1A1") == Version(build: "1A1"))
    }

    @Test("Wraps a list of Xcodes")
    func xcodeReleasesValue() throws {
        let xcodes = try decodedSample()
        let releases = XcodeReleases(xcodes: xcodes)
        #expect(releases.xcodes == xcodes)
    }
}
