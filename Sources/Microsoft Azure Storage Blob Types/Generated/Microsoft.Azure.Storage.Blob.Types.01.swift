public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct FilteredBlobResponse: Hashable, Sendable, XML.Coded {
        public var serviceEndpoint: String
        public var `where`: String
        public var blobs: [Microsoft.Azure.Storage.Blob.FilterBlobItem]
        public var nextMarker: String?

        public init(serviceEndpoint: String, where: String, blobs: [Microsoft.Azure.Storage.Blob.FilterBlobItem], nextMarker: String? = nil) {
            self.serviceEndpoint = serviceEndpoint
            self.`where` = `where`
            self.blobs = blobs
            self.nextMarker = nextMarker
        }
    }
}

extension Microsoft.Azure.Storage.Blob.FilteredBlobResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    serviceEndpoint: try XML.Member(attribute: "ServiceEndpoint", String.markup).required(in: xml),
                    where: try XML.Member("Where", String.markup).required(in: xml),
                    blobs: try XML.Member("Blobs", XML.Coder.list("Blob", Microsoft.Azure.Storage.Blob.FilterBlobItem.markup)).required(in: xml),
                    nextMarker: try XML.Member("NextMarker", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(attribute: "ServiceEndpoint", String.markup).write(value.serviceEndpoint, into: &xml)
                try XML.Member("Where", String.markup).write(value.`where`, into: &xml)
                try XML.Member("Blobs", XML.Coder.list("Blob", Microsoft.Azure.Storage.Blob.FilterBlobItem.markup)).write(value.blobs, into: &xml)
                try XML.Member("NextMarker", String.markup).write(value.nextMarker, into: &xml)
            }
        )
    }
}
