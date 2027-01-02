public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct StorageServiceStats: Hashable, Sendable, XML.Coded {
        public var geoReplication: Microsoft.Azure.Storage.Blob.GeoReplication?

        public init(geoReplication: Microsoft.Azure.Storage.Blob.GeoReplication? = nil) {
            self.geoReplication = geoReplication
        }
    }
}

extension Microsoft.Azure.Storage.Blob.StorageServiceStats {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    geoReplication: try XML.Member("GeoReplication", Microsoft.Azure.Storage.Blob.GeoReplication.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("GeoReplication", Microsoft.Azure.Storage.Blob.GeoReplication.markup).write(value.geoReplication, into: &xml)
            }
        )
    }
}
