public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct ArrowField: Hashable, Sendable, XML.Coded {
        public var type: String
        public var name: String?
        public var precision: Int32?
        public var scale: Int32?

        public init(type: String, name: String? = nil, precision: Int32? = nil, scale: Int32? = nil) {
            self.type = type
            self.name = name
            self.precision = precision
            self.scale = scale
        }
    }
}

extension Microsoft.Azure.Storage.Blob.ArrowField {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    type: try XML.Member("Type", String.markup).required(in: xml),
                    name: try XML.Member("Name", String.markup).optional(in: xml),
                    precision: try XML.Member("Precision", Int32.markup).optional(in: xml),
                    scale: try XML.Member("Scale", Int32.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Type", String.markup).write(value.type, into: &xml)
                try XML.Member("Name", String.markup).write(value.name, into: &xml)
                try XML.Member("Precision", Int32.markup).write(value.precision, into: &xml)
                try XML.Member("Scale", Int32.markup).write(value.scale, into: &xml)
            }
        )
    }
}
