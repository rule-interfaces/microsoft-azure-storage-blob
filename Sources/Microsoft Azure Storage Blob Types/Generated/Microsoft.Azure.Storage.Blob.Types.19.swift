public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct StaticWebsite: Hashable, Sendable, XML.Coded {
        public var enabled: Bool
        public var indexDocument: String?
        public var errorDocument404Path: String?
        public var defaultIndexDocumentPath: String?

        public init(enabled: Bool, indexDocument: String? = nil, errorDocument404Path: String? = nil, defaultIndexDocumentPath: String? = nil) {
            self.enabled = enabled
            self.indexDocument = indexDocument
            self.errorDocument404Path = errorDocument404Path
            self.defaultIndexDocumentPath = defaultIndexDocumentPath
        }
    }
}

extension Microsoft.Azure.Storage.Blob.StaticWebsite {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    enabled: try XML.Member("Enabled", Bool.markup).required(in: xml),
                    indexDocument: try XML.Member("IndexDocument", String.markup).optional(in: xml),
                    errorDocument404Path: try XML.Member("ErrorDocument404Path", String.markup).optional(in: xml),
                    defaultIndexDocumentPath: try XML.Member("DefaultIndexDocumentPath", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Enabled", Bool.markup).write(value.enabled, into: &xml)
                try XML.Member("IndexDocument", String.markup).write(value.indexDocument, into: &xml)
                try XML.Member("ErrorDocument404Path", String.markup).write(value.errorDocument404Path, into: &xml)
                try XML.Member("DefaultIndexDocumentPath", String.markup).write(value.defaultIndexDocumentPath, into: &xml)
            }
        )
    }
}
