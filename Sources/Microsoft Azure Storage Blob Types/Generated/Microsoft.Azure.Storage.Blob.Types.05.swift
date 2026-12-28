public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct PageList: Hashable, Sendable, XML.Coded {
        public var pageRange: [Microsoft.Azure.Storage.Blob.PageRange]?
        public var clearRange: [Microsoft.Azure.Storage.Blob.ClearRange]?
        public var nextMarker: String?

        public init(pageRange: [Microsoft.Azure.Storage.Blob.PageRange]? = nil, clearRange: [Microsoft.Azure.Storage.Blob.ClearRange]? = nil, nextMarker: String? = nil) {
            self.pageRange = pageRange
            self.clearRange = clearRange
            self.nextMarker = nextMarker
        }
    }
}

extension Microsoft.Azure.Storage.Blob.PageList {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    pageRange: try XML.Member(each: "PageRange", Microsoft.Azure.Storage.Blob.PageRange.markup).optional(in: xml),
                    clearRange: try XML.Member(each: "ClearRange", Microsoft.Azure.Storage.Blob.ClearRange.markup).optional(in: xml),
                    nextMarker: try XML.Member("NextMarker", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "PageRange", Microsoft.Azure.Storage.Blob.PageRange.markup).write(value.pageRange, into: &xml)
                try XML.Member(each: "ClearRange", Microsoft.Azure.Storage.Blob.ClearRange.markup).write(value.clearRange, into: &xml)
                try XML.Member("NextMarker", String.markup).write(value.nextMarker, into: &xml)
            }
        )
    }
}
