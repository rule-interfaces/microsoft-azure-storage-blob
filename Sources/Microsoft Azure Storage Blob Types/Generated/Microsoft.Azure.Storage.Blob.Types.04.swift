public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct BlobLayout: Hashable, Sendable, XML.Coded {
        public var ranges: Microsoft.Azure.Storage.Blob.BlobLayoutRanges?
        public var endpoints: Microsoft.Azure.Storage.Blob.BlobLayoutEndpoints?
        public var marker: String?
        public var nextMarker: String?
        public var maxResults: Int32?

        public init(
            ranges: Microsoft.Azure.Storage.Blob.BlobLayoutRanges? = nil,
            endpoints: Microsoft.Azure.Storage.Blob.BlobLayoutEndpoints? = nil,
            marker: String? = nil,
            nextMarker: String? = nil,
            maxResults: Int32? = nil
        ) {
            self.ranges = ranges
            self.endpoints = endpoints
            self.marker = marker
            self.nextMarker = nextMarker
            self.maxResults = maxResults
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobLayout {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    ranges: try XML.Member("Ranges", Microsoft.Azure.Storage.Blob.BlobLayoutRanges.markup).optional(in: xml),
                    endpoints: try XML.Member("Endpoints", Microsoft.Azure.Storage.Blob.BlobLayoutEndpoints.markup).optional(in: xml),
                    marker: try XML.Member("Marker", String.markup).optional(in: xml),
                    nextMarker: try XML.Member("NextMarker", String.markup).optional(in: xml),
                    maxResults: try XML.Member("MaxResults", Int32.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Ranges", Microsoft.Azure.Storage.Blob.BlobLayoutRanges.markup).write(value.ranges, into: &xml)
                try XML.Member("Endpoints", Microsoft.Azure.Storage.Blob.BlobLayoutEndpoints.markup).write(value.endpoints, into: &xml)
                try XML.Member("Marker", String.markup).write(value.marker, into: &xml)
                try XML.Member("NextMarker", String.markup).write(value.nextMarker, into: &xml)
                try XML.Member("MaxResults", Int32.markup).write(value.maxResults, into: &xml)
            }
        )
    }
}
