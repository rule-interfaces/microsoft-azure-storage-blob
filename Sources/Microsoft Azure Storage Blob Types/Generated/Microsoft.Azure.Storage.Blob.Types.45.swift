public import Coder
import Form_IETF_RFC_4648
import Form_IETF_RFC_9110
import Form_XML
public import IETF_RFC_4648
public import IETF_RFC_9110
public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct BlobProperties: Hashable, Sendable, XML.Coded {
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>
        public var etag: String
        public var creationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var contentLength: Int64?
        public var contentType: String?
        public var contentEncoding: String?
        public var contentLanguage: String?
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var contentDisposition: String?
        public var cacheControl: String?
        public var blobSequenceNumber: Int64?
        public var blobType: Microsoft.Azure.Storage.Blob.BlobProperties.BlobType?
        public var leaseStatus: Microsoft.Azure.Storage.Blob.BlobProperties.LeaseStatus?
        public var leaseState: Microsoft.Azure.Storage.Blob.BlobProperties.LeaseState?
        public var leaseDuration: Microsoft.Azure.Storage.Blob.BlobProperties.LeaseDuration?
        public var copyId: String?
        public var copyStatus: Microsoft.Azure.Storage.Blob.BlobProperties.CopyStatus?
        public var copySource: String?
        public var copyProgress: String?
        public var copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var copyStatusDescription: String?
        public var serverEncrypted: Bool?
        public var incrementalCopy: Bool?
        public var destinationSnapshot: String?
        public var deletedTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var remainingRetentionDays: Int32?
        public var accessTier: Microsoft.Azure.Storage.Blob.BlobProperties.AccessTier?
        public var accessTierInferred: Bool?
        public var archiveStatus: Microsoft.Azure.Storage.Blob.BlobProperties.ArchiveStatus?
        public var smartAccessTier: Microsoft.Azure.Storage.Blob.BlobProperties.SmartAccessTier?
        public var customerProvidedKeySha256: String?
        public var encryptionScope: String?
        public var accessTierChangeTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var tagCount: Int32?
        public var expiryTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var sealed: Bool?
        public var rehydratePriority: Microsoft.Azure.Storage.Blob.BlobProperties.RehydratePriority?
        public var lastAccessTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var immutabilityPolicyMode: Microsoft.Azure.Storage.Blob.BlobProperties.ImmutabilityPolicyMode?
        public var legalHold: Bool?

        @inline(never)
        public init(
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>,
            etag: String,
            creationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            contentLength: Int64? = nil,
            contentType: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentDisposition: String? = nil,
            cacheControl: String? = nil,
            blobSequenceNumber: Int64? = nil,
            blobType: Microsoft.Azure.Storage.Blob.BlobProperties.BlobType? = nil,
            leaseStatus: Microsoft.Azure.Storage.Blob.BlobProperties.LeaseStatus? = nil,
            leaseState: Microsoft.Azure.Storage.Blob.BlobProperties.LeaseState? = nil,
            leaseDuration: Microsoft.Azure.Storage.Blob.BlobProperties.LeaseDuration? = nil,
            copyId: String? = nil,
            copyStatus: Microsoft.Azure.Storage.Blob.BlobProperties.CopyStatus? = nil,
            copySource: String? = nil,
            copyProgress: String? = nil,
            copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            copyStatusDescription: String? = nil,
            serverEncrypted: Bool? = nil,
            incrementalCopy: Bool? = nil,
            destinationSnapshot: String? = nil,
            deletedTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            remainingRetentionDays: Int32? = nil,
            accessTier: Microsoft.Azure.Storage.Blob.BlobProperties.AccessTier? = nil,
            accessTierInferred: Bool? = nil,
            archiveStatus: Microsoft.Azure.Storage.Blob.BlobProperties.ArchiveStatus? = nil,
            smartAccessTier: Microsoft.Azure.Storage.Blob.BlobProperties.SmartAccessTier? = nil,
            customerProvidedKeySha256: String? = nil,
            encryptionScope: String? = nil,
            accessTierChangeTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            tagCount: Int32? = nil,
            expiryTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sealed: Bool? = nil,
            rehydratePriority: Microsoft.Azure.Storage.Blob.BlobProperties.RehydratePriority? = nil,
            lastAccessTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: Microsoft.Azure.Storage.Blob.BlobProperties.ImmutabilityPolicyMode? = nil,
            legalHold: Bool? = nil
        ) {
            self.lastModified = lastModified
            self.etag = etag
            self.creationTime = creationTime
            self.contentLength = contentLength
            self.contentType = contentType
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentMd5 = contentMd5
            self.contentDisposition = contentDisposition
            self.cacheControl = cacheControl
            self.blobSequenceNumber = blobSequenceNumber
            self.blobType = blobType
            self.leaseStatus = leaseStatus
            self.leaseState = leaseState
            self.leaseDuration = leaseDuration
            self.copyId = copyId
            self.copyStatus = copyStatus
            self.copySource = copySource
            self.copyProgress = copyProgress
            self.copyCompletionTime = copyCompletionTime
            self.copyStatusDescription = copyStatusDescription
            self.serverEncrypted = serverEncrypted
            self.incrementalCopy = incrementalCopy
            self.destinationSnapshot = destinationSnapshot
            self.deletedTime = deletedTime
            self.remainingRetentionDays = remainingRetentionDays
            self.accessTier = accessTier
            self.accessTierInferred = accessTierInferred
            self.archiveStatus = archiveStatus
            self.smartAccessTier = smartAccessTier
            self.customerProvidedKeySha256 = customerProvidedKeySha256
            self.encryptionScope = encryptionScope
            self.accessTierChangeTime = accessTierChangeTime
            self.tagCount = tagCount
            self.expiryTime = expiryTime
            self.sealed = sealed
            self.rehydratePriority = rehydratePriority
            self.lastAccessTime = lastAccessTime
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.legalHold = legalHold
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties.BlobType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BlockBlob": .blockBlob
            case "PageBlob": .pageBlob
            case "AppendBlob": .appendBlob
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blockBlob: "BlockBlob"
        case .pageBlob: "PageBlob"
        case .appendBlob: "AppendBlob"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties.LeaseStatus {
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

extension Microsoft.Azure.Storage.Blob.BlobProperties.LeaseState {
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

extension Microsoft.Azure.Storage.Blob.BlobProperties.LeaseDuration {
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

extension Microsoft.Azure.Storage.Blob.BlobProperties.CopyStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "success": .success
            case "failed": .failed
            case "aborted": .aborted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .success: "success"
        case .failed: "failed"
        case .aborted: "aborted"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties.AccessTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "P4": .p4
            case "P6": .p6
            case "P10": .p10
            case "P15": .p15
            case "P20": .p20
            case "P30": .p30
            case "P40": .p40
            case "P50": .p50
            case "P60": .p60
            case "P70": .p70
            case "P80": .p80
            case "Hot": .hot
            case "Cool": .cool
            case "Archive": .archive
            case "Premium": .premium
            case "Cold": .cold
            case "Smart": .smart
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .p4: "P4"
        case .p6: "P6"
        case .p10: "P10"
        case .p15: "P15"
        case .p20: "P20"
        case .p30: "P30"
        case .p40: "P40"
        case .p50: "P50"
        case .p60: "P60"
        case .p70: "P70"
        case .p80: "P80"
        case .hot: "Hot"
        case .cool: "Cool"
        case .archive: "Archive"
        case .premium: "Premium"
        case .cold: "Cold"
        case .smart: "Smart"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties.ArchiveStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rehydrate-pending-to-hot": .rehydratePendingToHot
            case "rehydrate-pending-to-cool": .rehydratePendingToCool
            case "rehydrate-pending-to-cold": .rehydratePendingToCold
            case "rehydrate-pending-to-smart": .rehydratePendingToSmart
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rehydratePendingToHot: "rehydrate-pending-to-hot"
        case .rehydratePendingToCool: "rehydrate-pending-to-cool"
        case .rehydratePendingToCold: "rehydrate-pending-to-cold"
        case .rehydratePendingToSmart: "rehydrate-pending-to-smart"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties.SmartAccessTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "P4": .p4
            case "P6": .p6
            case "P10": .p10
            case "P15": .p15
            case "P20": .p20
            case "P30": .p30
            case "P40": .p40
            case "P50": .p50
            case "P60": .p60
            case "P70": .p70
            case "P80": .p80
            case "Hot": .hot
            case "Cool": .cool
            case "Archive": .archive
            case "Premium": .premium
            case "Cold": .cold
            case "Smart": .smart
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .p4: "P4"
        case .p6: "P6"
        case .p10: "P10"
        case .p15: "P15"
        case .p20: "P20"
        case .p30: "P30"
        case .p40: "P40"
        case .p50: "P50"
        case .p60: "P60"
        case .p70: "P70"
        case .p80: "P80"
        case .hot: "Hot"
        case .cool: "Cool"
        case .archive: "Archive"
        case .premium: "Premium"
        case .cold: "Cold"
        case .smart: "Smart"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties.RehydratePriority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "High": .high
            case "Standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "High"
        case .standard: "Standard"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties.ImmutabilityPolicyMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mutable": .mutable
            case "locked": .locked
            case "unlocked": .unlocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mutable: "mutable"
        case .locked: "locked"
        case .unlocked: "unlocked"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    lastModified: try XML.Member("Last-Modified", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).required(in: xml),
                    etag: try XML.Member("Etag", String.markup).required(in: xml),
                    creationTime: try XML.Member("Creation-Time", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).optional(in: xml),
                    contentLength: try XML.Member("Content-Length", Int64.markup).optional(in: xml),
                    contentType: try XML.Member("Content-Type", String.markup).optional(in: xml),
                    contentEncoding: try XML.Member("Content-Encoding", String.markup).optional(in: xml),
                    contentLanguage: try XML.Member("Content-Language", String.markup).optional(in: xml),
                    contentMd5: try XML.Member("Content-MD5", XML.Coder(form: IETF.RFC.`4648`.Base64.Bytes.self)).optional(in: xml),
                    contentDisposition: try XML.Member("Content-Disposition", String.markup).optional(in: xml),
                    cacheControl: try XML.Member("Cache-Control", String.markup).optional(in: xml),
                    blobSequenceNumber: try XML.Member("x-ms-blob-sequence-number", Int64.markup).optional(in: xml),
                    blobType: try XML.Member("BlobType", Microsoft.Azure.Storage.Blob.BlobProperties.BlobType.markup).optional(in: xml),
                    leaseStatus: try XML.Member("LeaseStatus", Microsoft.Azure.Storage.Blob.BlobProperties.LeaseStatus.markup).optional(in: xml),
                    leaseState: try XML.Member("LeaseState", Microsoft.Azure.Storage.Blob.BlobProperties.LeaseState.markup).optional(in: xml),
                    leaseDuration: try XML.Member("LeaseDuration", Microsoft.Azure.Storage.Blob.BlobProperties.LeaseDuration.markup).optional(in: xml),
                    copyId: try XML.Member("CopyId", String.markup).optional(in: xml),
                    copyStatus: try XML.Member("CopyStatus", Microsoft.Azure.Storage.Blob.BlobProperties.CopyStatus.markup).optional(in: xml),
                    copySource: try XML.Member("CopySource", String.markup).optional(in: xml),
                    copyProgress: try XML.Member("CopyProgress", String.markup).optional(in: xml),
                    copyCompletionTime: try XML.Member("CopyCompletionTime", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).optional(in: xml),
                    copyStatusDescription: try XML.Member("CopyStatusDescription", String.markup).optional(in: xml),
                    serverEncrypted: try XML.Member("ServerEncrypted", Bool.markup).optional(in: xml),
                    incrementalCopy: try XML.Member("IncrementalCopy", Bool.markup).optional(in: xml),
                    destinationSnapshot: try XML.Member("DestinationSnapshot", String.markup).optional(in: xml),
                    deletedTime: try XML.Member("DeletedTime", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).optional(in: xml),
                    remainingRetentionDays: try XML.Member("RemainingRetentionDays", Int32.markup).optional(in: xml),
                    accessTier: try XML.Member("AccessTier", Microsoft.Azure.Storage.Blob.BlobProperties.AccessTier.markup).optional(in: xml),
                    accessTierInferred: try XML.Member("AccessTierInferred", Bool.markup).optional(in: xml),
                    archiveStatus: try XML.Member("ArchiveStatus", Microsoft.Azure.Storage.Blob.BlobProperties.ArchiveStatus.markup).optional(in: xml),
                    smartAccessTier: try XML.Member("SmartAccessTier", Microsoft.Azure.Storage.Blob.BlobProperties.SmartAccessTier.markup).optional(in: xml),
                    customerProvidedKeySha256: try XML.Member("CustomerProvidedKeySha256", String.markup).optional(in: xml),
                    encryptionScope: try XML.Member("EncryptionScope", String.markup).optional(in: xml),
                    accessTierChangeTime: try XML.Member("AccessTierChangeTime", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).optional(in: xml),
                    tagCount: try XML.Member("TagCount", Int32.markup).optional(in: xml),
                    expiryTime: try XML.Member("Expiry-Time", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).optional(in: xml),
                    sealed: try XML.Member("Sealed", Bool.markup).optional(in: xml),
                    rehydratePriority: try XML.Member("RehydratePriority", Microsoft.Azure.Storage.Blob.BlobProperties.RehydratePriority.markup).optional(in: xml),
                    lastAccessTime: try XML.Member("LastAccessTime", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).optional(in: xml),
                    immutabilityPolicyUntilDate: try XML.Member("ImmutabilityPolicyUntilDate", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).optional(in: xml),
                    immutabilityPolicyMode: try XML.Member("ImmutabilityPolicyMode", Microsoft.Azure.Storage.Blob.BlobProperties.ImmutabilityPolicyMode.markup).optional(in: xml),
                    legalHold: try XML.Member("LegalHold", Bool.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Creation-Time", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).write(value.creationTime, into: &xml)
                try XML.Member("Last-Modified", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).write(value.lastModified, into: &xml)
                try XML.Member("Etag", String.markup).write(value.etag, into: &xml)
                try XML.Member("Content-Length", Int64.markup).write(value.contentLength, into: &xml)
                try XML.Member("Content-Type", String.markup).write(value.contentType, into: &xml)
                try XML.Member("Content-Encoding", String.markup).write(value.contentEncoding, into: &xml)
                try XML.Member("Content-Language", String.markup).write(value.contentLanguage, into: &xml)
                try XML.Member("Content-MD5", XML.Coder(form: IETF.RFC.`4648`.Base64.Bytes.self)).write(value.contentMd5, into: &xml)
                try XML.Member("Content-Disposition", String.markup).write(value.contentDisposition, into: &xml)
                try XML.Member("Cache-Control", String.markup).write(value.cacheControl, into: &xml)
                try XML.Member("x-ms-blob-sequence-number", Int64.markup).write(value.blobSequenceNumber, into: &xml)
                try XML.Member("BlobType", Microsoft.Azure.Storage.Blob.BlobProperties.BlobType.markup).write(value.blobType, into: &xml)
                try XML.Member("LeaseStatus", Microsoft.Azure.Storage.Blob.BlobProperties.LeaseStatus.markup).write(value.leaseStatus, into: &xml)
                try XML.Member("LeaseState", Microsoft.Azure.Storage.Blob.BlobProperties.LeaseState.markup).write(value.leaseState, into: &xml)
                try XML.Member("LeaseDuration", Microsoft.Azure.Storage.Blob.BlobProperties.LeaseDuration.markup).write(value.leaseDuration, into: &xml)
                try XML.Member("CopyId", String.markup).write(value.copyId, into: &xml)
                try XML.Member("CopyStatus", Microsoft.Azure.Storage.Blob.BlobProperties.CopyStatus.markup).write(value.copyStatus, into: &xml)
                try XML.Member("CopySource", String.markup).write(value.copySource, into: &xml)
                try XML.Member("CopyProgress", String.markup).write(value.copyProgress, into: &xml)
                try XML.Member("CopyCompletionTime", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).write(value.copyCompletionTime, into: &xml)
                try XML.Member("CopyStatusDescription", String.markup).write(value.copyStatusDescription, into: &xml)
                try XML.Member("ServerEncrypted", Bool.markup).write(value.serverEncrypted, into: &xml)
                try XML.Member("IncrementalCopy", Bool.markup).write(value.incrementalCopy, into: &xml)
                try XML.Member("DestinationSnapshot", String.markup).write(value.destinationSnapshot, into: &xml)
                try XML.Member("DeletedTime", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).write(value.deletedTime, into: &xml)
                try XML.Member("RemainingRetentionDays", Int32.markup).write(value.remainingRetentionDays, into: &xml)
                try XML.Member("AccessTier", Microsoft.Azure.Storage.Blob.BlobProperties.AccessTier.markup).write(value.accessTier, into: &xml)
                try XML.Member("AccessTierInferred", Bool.markup).write(value.accessTierInferred, into: &xml)
                try XML.Member("ArchiveStatus", Microsoft.Azure.Storage.Blob.BlobProperties.ArchiveStatus.markup).write(value.archiveStatus, into: &xml)
                try XML.Member("SmartAccessTier", Microsoft.Azure.Storage.Blob.BlobProperties.SmartAccessTier.markup).write(value.smartAccessTier, into: &xml)
                try XML.Member("CustomerProvidedKeySha256", String.markup).write(value.customerProvidedKeySha256, into: &xml)
                try XML.Member("EncryptionScope", String.markup).write(value.encryptionScope, into: &xml)
                try XML.Member("AccessTierChangeTime", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).write(value.accessTierChangeTime, into: &xml)
                try XML.Member("TagCount", Int32.markup).write(value.tagCount, into: &xml)
                try XML.Member("Expiry-Time", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).write(value.expiryTime, into: &xml)
                try XML.Member("Sealed", Bool.markup).write(value.sealed, into: &xml)
                try XML.Member("RehydratePriority", Microsoft.Azure.Storage.Blob.BlobProperties.RehydratePriority.markup).write(value.rehydratePriority, into: &xml)
                try XML.Member("LastAccessTime", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).write(value.lastAccessTime, into: &xml)
                try XML.Member("ImmutabilityPolicyUntilDate", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9110`.Date>.self)).write(value.immutabilityPolicyUntilDate, into: &xml)
                try XML.Member("ImmutabilityPolicyMode", Microsoft.Azure.Storage.Blob.BlobProperties.ImmutabilityPolicyMode.markup).write(value.immutabilityPolicyMode, into: &xml)
                try XML.Member("LegalHold", Bool.markup).write(value.legalHold, into: &xml)
            }
        )
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties {
    public enum BlobType: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case blockBlob
        case pageBlob
        case appendBlob
        case other(String)
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties {
    public enum LeaseStatus: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case unlocked
        case locked
        case other(String)
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties {
    public enum LeaseState: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case leased
        case expired
        case breaking
        case broken
        case other(String)
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties {
    public enum LeaseDuration: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case infinite
        case fixed
        case other(String)
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties {
    public enum CopyStatus: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case aborted
        case other(String)
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties {
    public enum AccessTier: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case p4
        case p6
        case p10
        case p15
        case p20
        case p30
        case p40
        case p50
        case p60
        case p70
        case p80
        case hot
        case cool
        case archive
        case premium
        case cold
        case smart
        case other(String)
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties {
    public enum ArchiveStatus: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case rehydratePendingToHot
        case rehydratePendingToCool
        case rehydratePendingToCold
        case rehydratePendingToSmart
        case other(String)
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties {
    public enum SmartAccessTier: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case p4
        case p6
        case p10
        case p15
        case p20
        case p30
        case p40
        case p50
        case p60
        case p70
        case p80
        case hot
        case cool
        case archive
        case premium
        case cold
        case smart
        case other(String)
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties {
    public enum RehydratePriority: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case standard
        case other(String)
    }
}

extension Microsoft.Azure.Storage.Blob.BlobProperties {
    public enum ImmutabilityPolicyMode: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case mutable
        case locked
        case unlocked
        case other(String)
    }
}
