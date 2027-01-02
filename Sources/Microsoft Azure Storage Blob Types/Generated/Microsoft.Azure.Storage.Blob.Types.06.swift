import Form_IETF_RFC_4648
import Form_XML
public import IETF_RFC_4648
public import XML

extension Microsoft.Azure.Storage.Blob {
    public enum BlockLookup: Hashable, Sendable, XML.Coded {
        indirect case committed(IETF.RFC.`4648`.Base64.Bytes)
        indirect case uncommitted(IETF.RFC.`4648`.Base64.Bytes)
        indirect case latest(IETF.RFC.`4648`.Base64.Bytes)
        case other(XML)
    }
}

extension Microsoft.Azure.Storage.Blob.BlockLookup {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                if let value = try XML.Member("Committed", XML.Coder(form: IETF.RFC.`4648`.Base64.Bytes.self)).optional(in: xml) { return .committed(value) }
                if let value = try XML.Member("Uncommitted", XML.Coder(form: IETF.RFC.`4648`.Base64.Bytes.self)).optional(in: xml) { return .uncommitted(value) }
                if let value = try XML.Member("Latest", XML.Coder(form: IETF.RFC.`4648`.Base64.Bytes.self)).optional(in: xml) { return .latest(value) }
                return .other(xml)
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                switch value {
                case .committed(let value): try XML.Member("Committed", XML.Coder(form: IETF.RFC.`4648`.Base64.Bytes.self)).write(value, into: &xml)
                case .uncommitted(let value): try XML.Member("Uncommitted", XML.Coder(form: IETF.RFC.`4648`.Base64.Bytes.self)).write(value, into: &xml)
                case .latest(let value): try XML.Member("Latest", XML.Coder(form: IETF.RFC.`4648`.Base64.Bytes.self)).write(value, into: &xml)
                case .other(let value): try XML.markup.write(value, &xml)
                }
            }
        )
    }
}
