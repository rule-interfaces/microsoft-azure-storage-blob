public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct BlockList: Hashable, Sendable, XML.Coded {
        public var committedBlocks: [Microsoft.Azure.Storage.Blob.Block]?
        public var uncommittedBlocks: [Microsoft.Azure.Storage.Blob.Block]?

        public init(committedBlocks: [Microsoft.Azure.Storage.Blob.Block]? = nil, uncommittedBlocks: [Microsoft.Azure.Storage.Blob.Block]? = nil) {
            self.committedBlocks = committedBlocks
            self.uncommittedBlocks = uncommittedBlocks
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlockList {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    committedBlocks: try XML.Member("CommittedBlocks", XML.Coder.list("CommittedBlocks", Microsoft.Azure.Storage.Blob.Block.markup)).optional(in: xml),
                    uncommittedBlocks: try XML.Member("UncommittedBlocks", XML.Coder.list("UncommittedBlocks", Microsoft.Azure.Storage.Blob.Block.markup)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("CommittedBlocks", XML.Coder.list("CommittedBlocks", Microsoft.Azure.Storage.Blob.Block.markup)).write(value.committedBlocks, into: &xml)
                try XML.Member("UncommittedBlocks", XML.Coder.list("UncommittedBlocks", Microsoft.Azure.Storage.Blob.Block.markup)).write(value.uncommittedBlocks, into: &xml)
            }
        )
    }
}
