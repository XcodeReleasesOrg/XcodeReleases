import Foundation

/// A link associated with an ``Xcode`` release.
///
/// Not all links represent something that is downloadable. For example, a ``Link`` can represent the location to an ``Xcode``'s release notes,
/// or to some other associated resource. More ``Link`` values may be added in the future.
public struct Link: Codable, Equatable, Hashable, Sendable {
    
    /// The location of the resource associated with this link
    public var url: URL
    
    /// The platforms supported by this link, if applicable.
    ///
    /// This value is not present for non-executable links.
    public var architectures: [Architecture]?
    
    /// They size (in bytes) of the resource, if available
    public var sizeInBytes: Int?
    
    /// Checksum values for this link.
    ///
    /// For downloadable resources, the checksum helps guarantee file integrity. If a resource is downloaded and its checksum does not match,
    /// then it's possible the resource has been intercepted and replaced with a malicious payload.
    public var checksums: [Checksum: String]?
    
    /// The kind of resource this link represents
    public var kind: LinkKind
    
    /// Create a new Link
    /// - Parameters:
    ///   - url: The location of this link's resource
    ///   - architectures: The architectures supported by this link
    ///   - sizeInBytes: The size in bytes of the resource
    ///   - checksums: Checksums for this link
    ///   - kind: The kind of resource this link represents
    public init(url: URL, architectures: [Architecture]?, sizeInBytes: Int?, checksums: [Checksum: String]?, kind: LinkKind) {
        self.url = url
        self.architectures = architectures
        self.sizeInBytes = sizeInBytes
        self.checksums = checksums
        self.kind = kind
    }
}
