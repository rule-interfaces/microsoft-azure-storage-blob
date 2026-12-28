public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct ListBlobsHierarchicalResponse: Hashable, Sendable, XML.Coded {
        public var serviceEndpoint: String
        public var containerName: String
        public var blobs: Microsoft.Azure.Storage.Blob.BlobHierarchyList
        public var delimiter: String?
        public var prefix: String?
        public var marker: String?
        public var maxResults: Int32?
        public var nextMarker: String?

        public init(
            serviceEndpoint: String,
            containerName: String,
            blobs: Microsoft.Azure.Storage.Blob.BlobHierarchyList,
            delimiter: String? = nil,
            prefix: String? = nil,
            marker: String? = nil,
            maxResults: Int32? = nil,
            nextMarker: String? = nil
        ) {
            self.serviceEndpoint = serviceEndpoint
            self.containerName = containerName
            self.blobs = blobs
            self.delimiter = delimiter
            self.prefix = prefix
            self.marker = marker
            self.maxResults = maxResults
            self.nextMarker = nextMarker
        }
    }
}

extension Microsoft.Azure.Storage.Blob.ListBlobsHierarchicalResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    serviceEndpoint: try XML.Member(attribute: "ServiceEndpoint", String.markup).required(in: xml),
                    containerName: try XML.Member(attribute: "ContainerName", String.markup).required(in: xml),
                    blobs: try XML.Member("Blobs", Microsoft.Azure.Storage.Blob.BlobHierarchyList.markup).required(in: xml),
                    delimiter: try XML.Member("Delimiter", String.markup).optional(in: xml),
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml),
                    marker: try XML.Member("Marker", String.markup).optional(in: xml),
                    maxResults: try XML.Member("MaxResults", Int32.markup).optional(in: xml),
                    nextMarker: try XML.Member("NextMarker", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(attribute: "ServiceEndpoint", String.markup).write(value.serviceEndpoint, into: &xml)
                try XML.Member(attribute: "ContainerName", String.markup).write(value.containerName, into: &xml)
                try XML.Member("Delimiter", String.markup).write(value.delimiter, into: &xml)
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
                try XML.Member("Marker", String.markup).write(value.marker, into: &xml)
                try XML.Member("MaxResults", Int32.markup).write(value.maxResults, into: &xml)
                try XML.Member("Blobs", Microsoft.Azure.Storage.Blob.BlobHierarchyList.markup).write(value.blobs, into: &xml)
                try XML.Member("NextMarker", String.markup).write(value.nextMarker, into: &xml)
            }
        )
    }
}
