import Foundation

/// A protocol used to simplify implementing the ``Swift/Codable`` protocols in this package.
///
/// Do not use this protocol in your own code.
#if swift(>=5.8)
@_documentation(visibility: internal)
#endif
public protocol _StringType: Codable {
    
    var rawValue: String { get }
    
    init(rawValue: String)
    
}

extension _StringType {
    
    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        self.init(rawValue: try container.decode(String.self))
    }
    
    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(self.rawValue)
    }
    
}

@available(macOS 12.3, iOS 15.4, watchOS 8.5, tvOS 15.4, *)
extension _StringType where Self: CodingKeyRepresentable {
    
    @available(macOS 12.3, iOS 15.4, watchOS 8.5, tvOS 15.4, *)
    public var codingKey: any CodingKey {
        _CodingKey(stringValue: rawValue)
    }
    
    @available(macOS 12.3, iOS 15.4, watchOS 8.5, tvOS 15.4, *)
    public init?<T>(codingKey: T) where T : CodingKey {
        self.init(rawValue: codingKey.stringValue)
    }
    
}

private struct _CodingKey: CodingKey {
    let stringValue: String
    let intValue: Int?
    
    init(stringValue: String) {
        self.stringValue = stringValue
        self.intValue = Int(stringValue)
    }
    
    init(intValue: Int) {
        self.stringValue = "\(intValue)"
        self.intValue = intValue
    }
}
