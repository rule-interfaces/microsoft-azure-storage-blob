public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct RetentionPolicy: Hashable, Sendable, XML.Coded {
        public var enabled: Bool
        public var days: Int32?
        public var allowPermanentDelete: Bool?

        public init(enabled: Bool, days: Int32? = nil, allowPermanentDelete: Bool? = nil) {
            self.enabled = enabled
            self.days = days
            self.allowPermanentDelete = allowPermanentDelete
        }
    }
}

extension Microsoft.Azure.Storage.Blob.RetentionPolicy {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    enabled: try XML.Member("Enabled", Bool.markup).required(in: xml),
                    days: try XML.Member("Days", Int32.markup).optional(in: xml),
                    allowPermanentDelete: try XML.Member("AllowPermanentDelete", Bool.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Enabled", Bool.markup).write(value.enabled, into: &xml)
                try XML.Member("Days", Int32.markup).write(value.days, into: &xml)
                try XML.Member("AllowPermanentDelete", Bool.markup).write(value.allowPermanentDelete, into: &xml)
            }
        )
    }
}
