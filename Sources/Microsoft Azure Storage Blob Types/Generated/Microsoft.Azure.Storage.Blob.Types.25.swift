public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct ContainerItem: Hashable, Sendable, XML.Coded {
        public var name: String
        public var properties: Microsoft.Azure.Storage.Blob.ContainerProperties
        public var deleted: Bool?
        public var version: String?
        public var metadata: [String: String]?

        public init(name: String, properties: Microsoft.Azure.Storage.Blob.ContainerProperties, deleted: Bool? = nil, version: String? = nil, metadata: [String: String]? = nil) {
            self.name = name
            self.properties = properties
            self.deleted = deleted
            self.version = version
            self.metadata = metadata
        }
    }
}

extension Microsoft.Azure.Storage.Blob.ContainerItem {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    name: try XML.Member("Name", String.markup).required(in: xml),
                    properties: try XML.Member("Properties", Microsoft.Azure.Storage.Blob.ContainerProperties.markup).required(in: xml),
                    deleted: try XML.Member("Deleted", Bool.markup).optional(in: xml),
                    version: try XML.Member("Version", String.markup).optional(in: xml),
                    metadata: try XML.Member("Metadata", XML.Coder.dictionary(String.markup)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Name", String.markup).write(value.name, into: &xml)
                try XML.Member("Deleted", Bool.markup).write(value.deleted, into: &xml)
                try XML.Member("Version", String.markup).write(value.version, into: &xml)
                try XML.Member("Properties", Microsoft.Azure.Storage.Blob.ContainerProperties.markup).write(value.properties, into: &xml)
                try XML.Member("Metadata", XML.Coder.dictionary(String.markup)).write(value.metadata, into: &xml)
            }
        )
    }
}
