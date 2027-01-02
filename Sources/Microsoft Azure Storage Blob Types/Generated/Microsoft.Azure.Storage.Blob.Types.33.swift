public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct BlobItem: Hashable, Sendable, XML.Coded {
        public var name: Microsoft.Azure.Storage.Blob.BlobName
        public var properties: Microsoft.Azure.Storage.Blob.BlobProperties
        public var deleted: Bool?
        public var snapshot: String?
        public var versionId: String?
        public var isCurrentVersion: Bool?
        public var metadata: Microsoft.Azure.Storage.Blob.BlobMetadata?
        public var tags: Microsoft.Azure.Storage.Blob.BlobTags?
        public var orMetadata: [String: String]?
        public var hasVersionsOnly: Bool?

        @inline(never)
        public init(
            name: Microsoft.Azure.Storage.Blob.BlobName,
            properties: Microsoft.Azure.Storage.Blob.BlobProperties,
            deleted: Bool? = nil,
            snapshot: String? = nil,
            versionId: String? = nil,
            isCurrentVersion: Bool? = nil,
            metadata: Microsoft.Azure.Storage.Blob.BlobMetadata? = nil,
            tags: Microsoft.Azure.Storage.Blob.BlobTags? = nil,
            orMetadata: [String: String]? = nil,
            hasVersionsOnly: Bool? = nil
        ) {
            self.name = name
            self.properties = properties
            self.deleted = deleted
            self.snapshot = snapshot
            self.versionId = versionId
            self.isCurrentVersion = isCurrentVersion
            self.metadata = metadata
            self.tags = tags
            self.orMetadata = orMetadata
            self.hasVersionsOnly = hasVersionsOnly
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobItem {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    name: try XML.Member("Name", Microsoft.Azure.Storage.Blob.BlobName.markup).required(in: xml),
                    properties: try XML.Member("Properties", Microsoft.Azure.Storage.Blob.BlobProperties.markup).required(in: xml),
                    deleted: try XML.Member("Deleted", Bool.markup).optional(in: xml),
                    snapshot: try XML.Member("Snapshot", String.markup).optional(in: xml),
                    versionId: try XML.Member("VersionId", String.markup).optional(in: xml),
                    isCurrentVersion: try XML.Member("IsCurrentVersion", Bool.markup).optional(in: xml),
                    metadata: try XML.Member("Metadata", Microsoft.Azure.Storage.Blob.BlobMetadata.markup).optional(in: xml),
                    tags: try XML.Member("Tags", Microsoft.Azure.Storage.Blob.BlobTags.markup).optional(in: xml),
                    orMetadata: try XML.Member("OrMetadata", XML.Coder.dictionary(String.markup)).optional(in: xml),
                    hasVersionsOnly: try XML.Member("HasVersionsOnly", Bool.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Name", Microsoft.Azure.Storage.Blob.BlobName.markup).write(value.name, into: &xml)
                try XML.Member("Deleted", Bool.markup).write(value.deleted, into: &xml)
                try XML.Member("Snapshot", String.markup).write(value.snapshot, into: &xml)
                try XML.Member("VersionId", String.markup).write(value.versionId, into: &xml)
                try XML.Member("IsCurrentVersion", Bool.markup).write(value.isCurrentVersion, into: &xml)
                try XML.Member("Properties", Microsoft.Azure.Storage.Blob.BlobProperties.markup).write(value.properties, into: &xml)
                try XML.Member("Metadata", Microsoft.Azure.Storage.Blob.BlobMetadata.markup).write(value.metadata, into: &xml)
                try XML.Member("Tags", Microsoft.Azure.Storage.Blob.BlobTags.markup).write(value.tags, into: &xml)
                try XML.Member("OrMetadata", XML.Coder.dictionary(String.markup)).write(value.orMetadata, into: &xml)
                try XML.Member("HasVersionsOnly", Bool.markup).write(value.hasVersionsOnly, into: &xml)
            }
        )
    }
}
