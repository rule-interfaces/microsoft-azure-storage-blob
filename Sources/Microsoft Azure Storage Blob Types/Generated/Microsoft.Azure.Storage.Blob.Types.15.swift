public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct Metrics: Hashable, Sendable, XML.Coded {
        public var enabled: Bool
        public var version: String?
        public var includeApis: Bool?
        public var retentionPolicy: Microsoft.Azure.Storage.Blob.RetentionPolicy?

        public init(enabled: Bool, version: String? = nil, includeApis: Bool? = nil, retentionPolicy: Microsoft.Azure.Storage.Blob.RetentionPolicy? = nil) {
            self.enabled = enabled
            self.version = version
            self.includeApis = includeApis
            self.retentionPolicy = retentionPolicy
        }
    }
}

extension Microsoft.Azure.Storage.Blob.Metrics {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    enabled: try XML.Member("Enabled", Bool.markup).required(in: xml),
                    version: try XML.Member("Version", String.markup).optional(in: xml),
                    includeApis: try XML.Member("IncludeAPIs", Bool.markup).optional(in: xml),
                    retentionPolicy: try XML.Member("RetentionPolicy", Microsoft.Azure.Storage.Blob.RetentionPolicy.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Version", String.markup).write(value.version, into: &xml)
                try XML.Member("Enabled", Bool.markup).write(value.enabled, into: &xml)
                try XML.Member("IncludeAPIs", Bool.markup).write(value.includeApis, into: &xml)
                try XML.Member("RetentionPolicy", Microsoft.Azure.Storage.Blob.RetentionPolicy.markup).write(value.retentionPolicy, into: &xml)
            }
        )
    }
}
