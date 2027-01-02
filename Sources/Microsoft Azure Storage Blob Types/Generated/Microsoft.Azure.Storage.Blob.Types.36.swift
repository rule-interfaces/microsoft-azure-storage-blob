public import Coder
import Form_IETF_RFC_9110
import Form_XML
public import IETF_RFC_9110
public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct ContainerProperties: Hashable, Sendable, XML.Coded {
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>
        public var etag: String
        public var leaseStatus: Microsoft.Azure.Storage.Blob.ContainerProperties.LeaseStatus?
        public var leaseState: Microsoft.Azure.Storage.Blob.ContainerProperties.LeaseState?
        public var leaseDuration: Microsoft.Azure.Storage.Blob.ContainerProperties.LeaseDuration?
        public var publicAccess: Microsoft.Azure.Storage.Blob.ContainerProperties.PublicAccess?
        public var hasImmutabilityPolicy: Bool?
        public var hasLegalHold: Bool?
        public var defaultEncryptionScope: String?
        public var denyEncryptionScopeOverride: Bool?
        public var deletedTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var remainingRetentionDays: Int32?
        public var immutableStorageWithVersioningEnabled: Bool?

        public init(
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>,
            etag: String,
            leaseStatus: Microsoft.Azure.Storage.Blob.ContainerProperties.LeaseStatus? = nil,
            leaseState: Microsoft.Azure.Storage.Blob.ContainerProperties.LeaseState? = nil,
            leaseDuration: Microsoft.Azure.Storage.Blob.ContainerProperties.LeaseDuration? = nil,
            publicAccess: Microsoft.Azure.Storage.Blob.ContainerProperties.PublicAccess? = nil,
            hasImmutabilityPolicy: Bool? = nil,
            hasLegalHold: Bool? = nil,
            defaultEncryptionScope: String? = nil,
            denyEncryptionScopeOverride: Bool? = nil,
            deletedTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            remainingRetentionDays: Int32? = nil,
            immutableStorageWithVersioningEnabled: Bool? = nil
        ) {
            self.lastModified = lastModified
            self.etag = etag
            self.leaseStatus = leaseStatus
            self.leaseState = leaseState
            self.leaseDuration = leaseDuration
            self.publicAccess = publicAccess
            self.hasImmutabilityPolicy = hasImmutabilityPolicy
            self.hasLegalHold = hasLegalHold
            self.defaultEncryptionScope = defaultEncryptionScope
            self.denyEncryptionScopeOverride = denyEncryptionScopeOverride
            self.deletedTime = deletedTime
            self.remainingRetentionDays = remainingRetentionDays
            self.immutableStorageWithVersioningEnabled = immutableStorageWithVersioningEnabled
        }
    }
}

extension Microsoft.Azure.Storage.Blob.ContainerProperties.LeaseStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unlocked": .unlocked
            case "locked": .locked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unlocked: "unlocked"
        case .locked: "locked"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.Storage.Blob.ContainerProperties.LeaseState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "available": .available
            case "leased": .leased
            case "expired": .expired
            case "breaking": .breaking
            case "broken": .broken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "available"
        case .leased: "leased"
        case .expired: "expired"
        case .breaking: "breaking"
        case .broken: "broken"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.Storage.Blob.ContainerProperties.LeaseDuration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "infinite": .infinite
            case "fixed": .fixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .infinite: "infinite"
        case .fixed: "fixed"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.Storage.Blob.ContainerProperties.PublicAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blob": .blob
            case "container": .container
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blob: "blob"
        case .container: "container"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.Storage.Blob.ContainerProperties {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    lastModified: try XML.Member("Last-Modified", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).required(in: xml),
                    etag: try XML.Member("Etag", String.markup).required(in: xml),
                    leaseStatus: try XML.Member("LeaseStatus", Microsoft.Azure.Storage.Blob.ContainerProperties.LeaseStatus.markup).optional(in: xml),
                    leaseState: try XML.Member("LeaseState", Microsoft.Azure.Storage.Blob.ContainerProperties.LeaseState.markup).optional(in: xml),
                    leaseDuration: try XML.Member("LeaseDuration", Microsoft.Azure.Storage.Blob.ContainerProperties.LeaseDuration.markup).optional(in: xml),
                    publicAccess: try XML.Member("PublicAccess", Microsoft.Azure.Storage.Blob.ContainerProperties.PublicAccess.markup).optional(in: xml),
                    hasImmutabilityPolicy: try XML.Member("HasImmutabilityPolicy", Bool.markup).optional(in: xml),
                    hasLegalHold: try XML.Member("HasLegalHold", Bool.markup).optional(in: xml),
                    defaultEncryptionScope: try XML.Member("DefaultEncryptionScope", String.markup).optional(in: xml),
                    denyEncryptionScopeOverride: try XML.Member("DenyEncryptionScopeOverride", Bool.markup).optional(in: xml),
                    deletedTime: try XML.Member("DeletedTime", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).optional(in: xml),
                    remainingRetentionDays: try XML.Member("RemainingRetentionDays", Int32.markup).optional(in: xml),
                    immutableStorageWithVersioningEnabled: try XML.Member("ImmutableStorageWithVersioningEnabled", Bool.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Last-Modified", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).write(value.lastModified, into: &xml)
                try XML.Member("Etag", String.markup).write(value.etag, into: &xml)
                try XML.Member("LeaseStatus", Microsoft.Azure.Storage.Blob.ContainerProperties.LeaseStatus.markup).write(value.leaseStatus, into: &xml)
                try XML.Member("LeaseState", Microsoft.Azure.Storage.Blob.ContainerProperties.LeaseState.markup).write(value.leaseState, into: &xml)
                try XML.Member("LeaseDuration", Microsoft.Azure.Storage.Blob.ContainerProperties.LeaseDuration.markup).write(value.leaseDuration, into: &xml)
                try XML.Member("PublicAccess", Microsoft.Azure.Storage.Blob.ContainerProperties.PublicAccess.markup).write(value.publicAccess, into: &xml)
                try XML.Member("HasImmutabilityPolicy", Bool.markup).write(value.hasImmutabilityPolicy, into: &xml)
                try XML.Member("HasLegalHold", Bool.markup).write(value.hasLegalHold, into: &xml)
                try XML.Member("DefaultEncryptionScope", String.markup).write(value.defaultEncryptionScope, into: &xml)
                try XML.Member("DenyEncryptionScopeOverride", Bool.markup).write(value.denyEncryptionScopeOverride, into: &xml)
                try XML.Member("DeletedTime", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).write(value.deletedTime, into: &xml)
                try XML.Member("RemainingRetentionDays", Int32.markup).write(value.remainingRetentionDays, into: &xml)
                try XML.Member("ImmutableStorageWithVersioningEnabled", Bool.markup).write(value.immutableStorageWithVersioningEnabled, into: &xml)
            }
        )
    }
}

extension Microsoft.Azure.Storage.Blob.ContainerProperties {
    public enum LeaseStatus: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case unlocked
        case locked
        case other(String)
    }
}

extension Microsoft.Azure.Storage.Blob.ContainerProperties {
    public enum LeaseState: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case leased
        case expired
        case breaking
        case broken
        case other(String)
    }
}

extension Microsoft.Azure.Storage.Blob.ContainerProperties {
    public enum LeaseDuration: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case infinite
        case fixed
        case other(String)
    }
}

extension Microsoft.Azure.Storage.Blob.ContainerProperties {
    public enum PublicAccess: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case blob
        case container
        case other(String)
    }
}
