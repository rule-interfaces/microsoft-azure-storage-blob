public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
import Form_IETF_RFC_4648
import Form_XML
public import IETF_RFC_3339
public import IETF_RFC_4648
public import IETF_RFC_9562
public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct UserDelegationKey: Hashable, Sendable, XML.Coded {
        public var signedOid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var signedTid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var signedStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var signedExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var signedService: String
        public var signedVersion: String
        public var value: IETF.RFC.`4648`.Base64.Bytes
        public var signedDelegatedUserTid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            signedOid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            signedTid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            signedStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            signedExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            signedService: String,
            signedVersion: String,
            value: IETF.RFC.`4648`.Base64.Bytes,
            signedDelegatedUserTid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.signedOid = signedOid
            self.signedTid = signedTid
            self.signedStart = signedStart
            self.signedExpiry = signedExpiry
            self.signedService = signedService
            self.signedVersion = signedVersion
            self.value = value
            self.signedDelegatedUserTid = signedDelegatedUserTid
        }
    }
}

extension Microsoft.Azure.Storage.Blob.UserDelegationKey {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    signedOid: try XML.Member("SignedOid", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)).required(in: xml),
                    signedTid: try XML.Member("SignedTid", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)).required(in: xml),
                    signedStart: try XML.Member("SignedStart", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).required(in: xml),
                    signedExpiry: try XML.Member("SignedExpiry", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).required(in: xml),
                    signedService: try XML.Member("SignedService", String.markup).required(in: xml),
                    signedVersion: try XML.Member("SignedVersion", String.markup).required(in: xml),
                    value: try XML.Member("Value", XML.Coder(form: IETF.RFC.`4648`.Base64.Bytes.self)).required(in: xml),
                    signedDelegatedUserTid: try XML.Member("SignedDelegatedUserTid", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("SignedOid", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)).write(value.signedOid, into: &xml)
                try XML.Member("SignedTid", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)).write(value.signedTid, into: &xml)
                try XML.Member("SignedStart", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.signedStart, into: &xml)
                try XML.Member("SignedExpiry", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.signedExpiry, into: &xml)
                try XML.Member("SignedService", String.markup).write(value.signedService, into: &xml)
                try XML.Member("SignedVersion", String.markup).write(value.signedVersion, into: &xml)
                try XML.Member("SignedDelegatedUserTid", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)).write(value.signedDelegatedUserTid, into: &xml)
                try XML.Member("Value", XML.Coder(form: IETF.RFC.`4648`.Base64.Bytes.self)).write(value.value, into: &xml)
            }
        )
    }
}

extension Microsoft.Azure.Storage.Blob.UserDelegationKey: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "signedOid": signedOid as Any,
                "signedTid": signedTid as Any,
                "signedStart": signedStart as Any,
                "signedExpiry": signedExpiry as Any,
                "signedService": signedService as Any,
                "signedVersion": signedVersion as Any,
                "value": "hidden",
                "signedDelegatedUserTid": signedDelegatedUserTid as Any,
            ],
            displayStyle: .struct
        )
    }
}
