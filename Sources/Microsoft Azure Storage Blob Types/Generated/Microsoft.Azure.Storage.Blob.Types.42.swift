public import Coder
import Form_IETF_RFC_3339
import Form_XML
public import IETF_RFC_3339
public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct AccessPolicy: Hashable, Sendable, XML.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var permission: String?

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, permission: String? = nil) {
            self.start = start
            self.expiry = expiry
            self.permission = permission
        }
    }
}

extension Microsoft.Azure.Storage.Blob.AccessPolicy {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    start: try XML.Member("Start", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).optional(in: xml),
                    expiry: try XML.Member("Expiry", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).optional(in: xml),
                    permission: try XML.Member("Permission", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Start", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.start, into: &xml)
                try XML.Member("Expiry", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.expiry, into: &xml)
                try XML.Member("Permission", String.markup).write(value.permission, into: &xml)
            }
        )
    }
}
