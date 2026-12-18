import Foundation
import Testing
@testable import XcodeReleases

/// The fixture entries, decoded.
func decodedSample() throws -> [Xcode] {
    try JSONDecoder().decode(XcodeReleases.self, from: Fixtures.sampleData).xcodes
}

func decodedSample(at index: Int) throws -> Xcode {
    try decodedSample()[index]
}

/// Encodes a value and parses the result back into plain Foundation objects, to inspect the JSON's shape.
func jsonObject<T: Encodable>(_ value: T) throws -> Any {
    let data = try JSONEncoder().encode(value)
    return try JSONSerialization.jsonObject(with: data, options: [.fragmentsAllowed])
}

/// Decodes a single value from a JSON string.
func decode<T: Decodable>(_ type: T.Type, _ json: String) throws -> T {
    try JSONDecoder().decode(type, from: Data(json.utf8))
}

/// A minimal valid entry, with optional extra top-level keys spliced in.
func minimalXcodeJSON(extra: String = "") -> String {
    """
    {
      "name": "Xcode",
      "version": { "number": "1.0", "build": "1A1" },
      "releaseKind": { "name": "release" },
      "releaseDate": { "year": 2024, "month": 1, "day": 2 },
      "supportedOSRange": { "minimum": { "number": "14.0" } }\(extra.isEmpty ? "" : ",\n" + extra)
    }
    """
}
