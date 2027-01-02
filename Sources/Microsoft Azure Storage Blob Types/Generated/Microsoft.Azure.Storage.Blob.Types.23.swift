public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct FilterBlobItem: Hashable, Sendable, XML.Coded {
        public var name: String
        public var containerName: String
        public var tags: Microsoft.Azure.Storage.Blob.BlobTags?
        public var versionId: String?
        public var isCurrentVersion: Bool?

        public init(name: String, containerName: String, tags: Microsoft.Azure.Storage.Blob.BlobTags? = nil, versionId: String? = nil, isCurrentVersion: Bool? = nil) {
            self.name = name
            self.containerName = containerName
            self.tags = tags
            self.versionId = versionId
            self.isCurrentVersion = isCurrentVersion
        }
    }
}

extension Microsoft.Azure.Storage.Blob.FilterBlobItem {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    name: try XML.Member("Name", String.markup).required(in: xml),
                    containerName: try XML.Member("ContainerName", String.markup).required(in: xml),
                    tags: try XML.Member("Tags", Microsoft.Azure.Storage.Blob.BlobTags.markup).optional(in: xml),
                    versionId: try XML.Member("VersionId", String.markup).optional(in: xml),
                    isCurrentVersion: try XML.Member("IsCurrentVersion", Bool.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Name", String.markup).write(value.name, into: &xml)
                try XML.Member("ContainerName", String.markup).write(value.containerName, into: &xml)
                try XML.Member("Tags", Microsoft.Azure.Storage.Blob.BlobTags.markup).write(value.tags, into: &xml)
                try XML.Member("VersionId", String.markup).write(value.versionId, into: &xml)
                try XML.Member("IsCurrentVersion", Bool.markup).write(value.isCurrentVersion, into: &xml)
            }
        )
    }
}
