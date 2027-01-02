import Form_IETF_RFC_4648
import Form_XML
public import IETF_RFC_4648
public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct Block: Hashable, Sendable, XML.Coded {
        public var name: IETF.RFC.`4648`.Base64.Bytes
        public var size: Int64

        public init(name: IETF.RFC.`4648`.Base64.Bytes, size: Int64) {
            self.name = name
            self.size = size
        }
    }
}

extension Microsoft.Azure.Storage.Blob.Block {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    name: try XML.Member("Name", XML.Coder(form: IETF.RFC.`4648`.Base64.Bytes.self)).required(in: xml),
                    size: try XML.Member("Size", Int64.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Name", XML.Coder(form: IETF.RFC.`4648`.Base64.Bytes.self)).write(value.name, into: &xml)
                try XML.Member("Size", Int64.markup).write(value.size, into: &xml)
            }
        )
    }
}
