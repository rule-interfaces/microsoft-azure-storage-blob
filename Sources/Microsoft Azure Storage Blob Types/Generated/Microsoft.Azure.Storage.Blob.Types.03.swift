public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct ListContainersResponse: Hashable, Sendable, XML.Coded {
        public var serviceEndpoint: String
        public var containers: [Microsoft.Azure.Storage.Blob.ContainerItem]
        public var prefix: String?
        public var marker: String?
        public var maxResults: Int32?
        public var nextMarker: String?

        public init(
            serviceEndpoint: String,
            containers: [Microsoft.Azure.Storage.Blob.ContainerItem],
            prefix: String? = nil,
            marker: String? = nil,
            maxResults: Int32? = nil,
            nextMarker: String? = nil
        ) {
            self.serviceEndpoint = serviceEndpoint
            self.containers = containers
            self.prefix = prefix
            self.marker = marker
            self.maxResults = maxResults
            self.nextMarker = nextMarker
        }
    }
}

extension Microsoft.Azure.Storage.Blob.ListContainersResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    serviceEndpoint: try XML.Member(attribute: "ServiceEndpoint", String.markup).required(in: xml),
                    containers: try XML.Member("Containers", XML.Coder.list("Container", Microsoft.Azure.Storage.Blob.ContainerItem.markup)).required(in: xml),
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml),
                    marker: try XML.Member("Marker", String.markup).optional(in: xml),
                    maxResults: try XML.Member("MaxResults", Int32.markup).optional(in: xml),
                    nextMarker: try XML.Member("NextMarker", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(attribute: "ServiceEndpoint", String.markup).write(value.serviceEndpoint, into: &xml)
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
                try XML.Member("Marker", String.markup).write(value.marker, into: &xml)
                try XML.Member("MaxResults", Int32.markup).write(value.maxResults, into: &xml)
                try XML.Member("Containers", XML.Coder.list("Container", Microsoft.Azure.Storage.Blob.ContainerItem.markup)).write(value.containers, into: &xml)
                try XML.Member("NextMarker", String.markup).write(value.nextMarker, into: &xml)
            }
        )
    }
}
