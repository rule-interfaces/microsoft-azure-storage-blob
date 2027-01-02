public import Coder
import Form_IETF_RFC_9110
import Form_XML
public import IETF_RFC_9110
public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct GeoReplication: Hashable, Sendable, XML.Coded {
        public var status: Microsoft.Azure.Storage.Blob.GeoReplication.Status
        public var lastSyncTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>

        public init(status: Microsoft.Azure.Storage.Blob.GeoReplication.Status, lastSyncTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>) {
            self.status = status
            self.lastSyncTime = lastSyncTime
        }
    }
}

extension Microsoft.Azure.Storage.Blob.GeoReplication.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "live": .live
            case "bootstrap": .bootstrap
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .live: "live"
        case .bootstrap: "bootstrap"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.Storage.Blob.GeoReplication {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    status: try XML.Member("Status", Microsoft.Azure.Storage.Blob.GeoReplication.Status.markup).required(in: xml),
                    lastSyncTime: try XML.Member("LastSyncTime", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Status", Microsoft.Azure.Storage.Blob.GeoReplication.Status.markup).write(value.status, into: &xml)
                try XML.Member("LastSyncTime", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).write(value.lastSyncTime, into: &xml)
            }
        )
    }
}

extension Microsoft.Azure.Storage.Blob.GeoReplication {
    public enum Status: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case bootstrap
        case unavailable
        case other(String)
    }
}
