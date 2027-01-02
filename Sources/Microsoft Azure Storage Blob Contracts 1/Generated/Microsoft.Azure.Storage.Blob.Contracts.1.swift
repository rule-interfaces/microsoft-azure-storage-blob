public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
import Form_IETF_RFC_4648
import Form_IETF_RFC_9110
public import Form_Macros
import Form_XML
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import IETF_RFC_3339
public import IETF_RFC_4648
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Microsoft_Azure_Storage_Blob_Types
public import XML

extension MicrosoftAzureStorageBlobContracts1 {
    public enum Request {}
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UploadPagesFromUrlQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct UploadPagesFromUrlHeaders: Hashable, HTTP.Header.Record {
        public var copySource: String
        public var sourceRange: String
        public var range: String
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var sourceContentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var encryptionScope: String?
        public var leaseId: String?
        public var ifSequenceNumberLe: Int64?
        public var ifSequenceNumberLt: Int64?
        public var ifSequenceNumberEq: Int64?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?
        public var sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var sourceIfMatch: String?
        public var sourceIfNoneMatch: String?
        public var copySourceAuthorization: String?
        public var fileRequestIntent: String?
        public var sourceEncryptionKey: String?
        public var sourceEncryptionKeySha256: String?
        public var sourceEncryptionAlgorithm: String?

        public init(
            copySource: String,
            sourceRange: String,
            range: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            sourceContentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            leaseId: String? = nil,
            ifSequenceNumberLe: Int64? = nil,
            ifSequenceNumberLt: Int64? = nil,
            ifSequenceNumberEq: Int64? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfMatch: String? = nil,
            sourceIfNoneMatch: String? = nil,
            copySourceAuthorization: String? = nil,
            fileRequestIntent: String? = nil,
            sourceEncryptionKey: String? = nil,
            sourceEncryptionKeySha256: String? = nil,
            sourceEncryptionAlgorithm: String? = nil
        ) {
            self.copySource = copySource
            self.sourceRange = sourceRange
            self.range = range
            self.clientRequestId = clientRequestId
            self.sourceContentMd5 = sourceContentMd5
            self.sourceContentCrc64 = sourceContentCrc64
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.leaseId = leaseId
            self.ifSequenceNumberLe = ifSequenceNumberLe
            self.ifSequenceNumberLt = ifSequenceNumberLt
            self.ifSequenceNumberEq = ifSequenceNumberEq
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.sourceIfModifiedSince = sourceIfModifiedSince
            self.sourceIfUnmodifiedSince = sourceIfUnmodifiedSince
            self.sourceIfMatch = sourceIfMatch
            self.sourceIfNoneMatch = sourceIfNoneMatch
            self.copySourceAuthorization = copySourceAuthorization
            self.fileRequestIntent = fileRequestIntent
            self.sourceEncryptionKey = sourceEncryptionKey
            self.sourceEncryptionKeySha256 = sourceEncryptionKeySha256
            self.sourceEncryptionAlgorithm = sourceEncryptionAlgorithm
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ChangeLeaseContainerBlobQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct ChangeLeaseContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var leaseId: String
        public var proposedLeaseId: String
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?

        public init(
            leaseId: String,
            proposedLeaseId: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.leaseId = leaseId
            self.proposedLeaseId = proposedLeaseId
            self.clientRequestId = clientRequestId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SubmitBatchQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct SubmitBatchQueryHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FindBlobsByTagsQuery: Hashable, Sendable, Form.Coded {
        public var `where`: String
        public var timeout: Int32?
        public var marker: String?
        @Named("maxresults")
        public var maxResults: Int32?
        public var include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQuery.Include>?

        public init(
            where: String,
            timeout: Int32? = nil,
            marker: String? = nil,
            maxResults: Int32? = nil,
            include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQuery.Include>? = nil
        ) {
            self.`where` = `where`
            self.timeout = timeout
            self.marker = marker
            self.maxResults = maxResults
            self.include = include
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct FindBlobsByTagsQueryHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StageBlockFromUrlQuery: Hashable, Sendable, Form.Coded {
        @Named("blockid")
        public var blockId: IETF.RFC.`4648`.Base64.Bytes
        public var timeout: Int32?

        public init(blockId: IETF.RFC.`4648`.Base64.Bytes, timeout: Int32? = nil) {
            self.blockId = blockId
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct StageBlockFromUrlHeaders: Hashable, HTTP.Header.Record {
        public var copySource: String
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sourceRange: String?
        public var sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var sourceContentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var encryptionScope: String?
        public var leaseId: String?
        public var sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var sourceIfMatch: String?
        public var sourceIfNoneMatch: String?
        public var copySourceAuthorization: String?
        public var fileRequestIntent: String?
        public var sourceEncryptionKey: String?
        public var sourceEncryptionKeySha256: String?
        public var sourceEncryptionAlgorithm: String?

        public init(
            copySource: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceRange: String? = nil,
            sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            sourceContentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            leaseId: String? = nil,
            sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfMatch: String? = nil,
            sourceIfNoneMatch: String? = nil,
            copySourceAuthorization: String? = nil,
            fileRequestIntent: String? = nil,
            sourceEncryptionKey: String? = nil,
            sourceEncryptionKeySha256: String? = nil,
            sourceEncryptionAlgorithm: String? = nil
        ) {
            self.copySource = copySource
            self.clientRequestId = clientRequestId
            self.sourceRange = sourceRange
            self.sourceContentMd5 = sourceContentMd5
            self.sourceContentCrc64 = sourceContentCrc64
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.leaseId = leaseId
            self.sourceIfModifiedSince = sourceIfModifiedSince
            self.sourceIfUnmodifiedSince = sourceIfUnmodifiedSince
            self.sourceIfMatch = sourceIfMatch
            self.sourceIfNoneMatch = sourceIfNoneMatch
            self.copySourceAuthorization = copySourceAuthorization
            self.fileRequestIntent = fileRequestIntent
            self.sourceEncryptionKey = sourceEncryptionKey
            self.sourceEncryptionKeySha256 = sourceEncryptionKeySha256
            self.sourceEncryptionAlgorithm = sourceEncryptionAlgorithm
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AbortCopyFromUrlQuery: Hashable, Sendable, Form.Coded {
        @Named("copyid")
        public var copyId: String
        public var timeout: Int32?

        public init(copyId: String, timeout: Int32? = nil) {
            self.copyId = copyId
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct AbortCopyFromUrlHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, leaseId: String? = nil) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountInfoContainerBlobQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct GetAccountInfoContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AcquireLeaseContainerBlobQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct AcquireLeaseContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var leaseDuration: Int32
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var proposedLeaseId: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?

        public init(
            leaseDuration: Int32,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            proposedLeaseId: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.leaseDuration = leaseDuration
            self.clientRequestId = clientRequestId
            self.proposedLeaseId = proposedLeaseId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReleaseLeaseContainerBlobQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct ReleaseLeaseContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var leaseId: String
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?

        public init(
            leaseId: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.leaseId = leaseId
            self.clientRequestId = clientRequestId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RenewLeaseContainerBlobQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct RenewLeaseContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var leaseId: String
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?

        public init(
            leaseId: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.leaseId = leaseId
            self.clientRequestId = clientRequestId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UploadPagesQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct UploadPagesHeaders: Hashable, HTTP.Header.Record {
        public var range: String
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var leaseId: String?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var encryptionScope: String?
        public var ifSequenceNumberLe: Int64?
        public var ifSequenceNumberLt: Int64?
        public var ifSequenceNumberEq: Int64?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?
        public var structuredBody: String?
        public var structuredContentLength: Int64?

        public init(
            range: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            leaseId: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            ifSequenceNumberLe: Int64? = nil,
            ifSequenceNumberLt: Int64? = nil,
            ifSequenceNumberEq: Int64? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            structuredBody: String? = nil,
            structuredContentLength: Int64? = nil
        ) {
            self.range = range
            self.clientRequestId = clientRequestId
            self.contentMd5 = contentMd5
            self.contentCrc64 = contentCrc64
            self.leaseId = leaseId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifSequenceNumberLe = ifSequenceNumberLe
            self.ifSequenceNumberLt = ifSequenceNumberLt
            self.ifSequenceNumberEq = ifSequenceNumberEq
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.structuredBody = structuredBody
            self.structuredContentLength = structuredContentLength
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteImmutabilityPolicyQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?
        public var snapshot: String?
        @Named("versionid")
        public var versionId: String?

        public init(timeout: Int32? = nil, snapshot: String? = nil, versionId: String? = nil) {
            self.timeout = timeout
            self.snapshot = snapshot
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct DeleteImmutabilityPolicyHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ClearPagesQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct ClearPagesHeaders: Hashable, HTTP.Header.Record {
        public var range: String
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var encryptionScope: String?
        public var ifSequenceNumberLe: Int64?
        public var ifSequenceNumberLt: Int64?
        public var ifSequenceNumberEq: Int64?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?

        public init(
            range: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            ifSequenceNumberLe: Int64? = nil,
            ifSequenceNumberLt: Int64? = nil,
            ifSequenceNumberEq: Int64? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.range = range
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifSequenceNumberLe = ifSequenceNumberLe
            self.ifSequenceNumberLt = ifSequenceNumberLt
            self.ifSequenceNumberEq = ifSequenceNumberEq
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBlockListQuery: Hashable, Sendable, Form.Coded {
        @Named("blocklisttype")
        public var blockListType: MicrosoftAzureStorageBlobContracts1.Request.GetBlockListQuery.BlockListType
        public var snapshot: String?
        public var timeout: Int32?

        public init(blockListType: MicrosoftAzureStorageBlobContracts1.Request.GetBlockListQuery.BlockListType, snapshot: String? = nil, timeout: Int32? = nil) {
            self.blockListType = blockListType
            self.snapshot = snapshot
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct GetBlockListHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var ifTags: String?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, leaseId: String? = nil, ifTags: String? = nil) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AppendBlockFromUrlQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct AppendBlockFromUrlHeaders: Hashable, HTTP.Header.Record {
        public var copySource: String
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sourceRange: String?
        public var sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var sourceContentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var encryptionScope: String?
        public var leaseId: String?
        public var blobConditionMaxsize: Int64?
        public var blobConditionAppendpos: Int64?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?
        public var sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var sourceIfMatch: String?
        public var sourceIfNoneMatch: String?
        public var copySourceAuthorization: String?
        public var fileRequestIntent: String?
        public var sourceEncryptionKey: String?
        public var sourceEncryptionKeySha256: String?
        public var sourceEncryptionAlgorithm: String?

        public init(
            copySource: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceRange: String? = nil,
            sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            sourceContentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            leaseId: String? = nil,
            blobConditionMaxsize: Int64? = nil,
            blobConditionAppendpos: Int64? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfMatch: String? = nil,
            sourceIfNoneMatch: String? = nil,
            copySourceAuthorization: String? = nil,
            fileRequestIntent: String? = nil,
            sourceEncryptionKey: String? = nil,
            sourceEncryptionKeySha256: String? = nil,
            sourceEncryptionAlgorithm: String? = nil
        ) {
            self.copySource = copySource
            self.clientRequestId = clientRequestId
            self.sourceRange = sourceRange
            self.sourceContentMd5 = sourceContentMd5
            self.sourceContentCrc64 = sourceContentCrc64
            self.contentMd5 = contentMd5
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.leaseId = leaseId
            self.blobConditionMaxsize = blobConditionMaxsize
            self.blobConditionAppendpos = blobConditionAppendpos
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.sourceIfModifiedSince = sourceIfModifiedSince
            self.sourceIfUnmodifiedSince = sourceIfUnmodifiedSince
            self.sourceIfMatch = sourceIfMatch
            self.sourceIfNoneMatch = sourceIfNoneMatch
            self.copySourceAuthorization = copySourceAuthorization
            self.fileRequestIntent = fileRequestIntent
            self.sourceEncryptionKey = sourceEncryptionKey
            self.sourceEncryptionKeySha256 = sourceEncryptionKeySha256
            self.sourceEncryptionAlgorithm = sourceEncryptionAlgorithm
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StageBlockQuery: Hashable, Sendable, Form.Coded {
        @Named("blockid")
        public var blockId: IETF.RFC.`4648`.Base64.Bytes
        public var timeout: Int32?

        public init(blockId: IETF.RFC.`4648`.Base64.Bytes, timeout: Int32? = nil) {
            self.blockId = blockId
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct StageBlockHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var leaseId: String?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var encryptionScope: String?
        public var structuredBody: String?
        public var structuredContentLength: Int64?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            leaseId: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            structuredBody: String? = nil,
            structuredContentLength: Int64? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.contentMd5 = contentMd5
            self.contentCrc64 = contentCrc64
            self.leaseId = leaseId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.structuredBody = structuredBody
            self.structuredContentLength = structuredContentLength
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetExpiryQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct SetExpiryHeaders: Hashable, HTTP.Header.Record {
        public var expiryOption: MicrosoftAzureStorageBlobContracts1.Request.SetExpiryHeaders.Values.ExpiryOption
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var expiryTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(
            expiryOption: MicrosoftAzureStorageBlobContracts1.Request.SetExpiryHeaders.Values.ExpiryOption,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            expiryTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
        ) {
            self.expiryOption = expiryOption
            self.clientRequestId = clientRequestId
            self.expiryTime = expiryTime
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetImmutabilityPolicyQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?
        public var snapshot: String?
        @Named("versionid")
        public var versionId: String?

        public init(timeout: Int32? = nil, snapshot: String? = nil, versionId: String? = nil) {
            self.timeout = timeout
            self.snapshot = snapshot
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct SetImmutabilityPolicyHeaders: Hashable, HTTP.Header.Record {
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyHeaders.Values.ImmutabilityPolicyMode?

        public init(
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyHeaders.Values.ImmutabilityPolicyMode? = nil
        ) {
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.clientRequestId = clientRequestId
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.immutabilityPolicyMode = immutabilityPolicyMode
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CopyIncrementalQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct CopyIncrementalHeaders: Hashable, HTTP.Header.Record {
        public var copySource: String
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?

        public init(
            copySource: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.copySource = copySource
            self.clientRequestId = clientRequestId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ChangeLeaseContainerQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct ChangeLeaseContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var leaseId: String
        public var proposedLeaseId: String
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(
            leaseId: String,
            proposedLeaseId: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
        ) {
            self.leaseId = leaseId
            self.proposedLeaseId = proposedLeaseId
            self.clientRequestId = clientRequestId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AcquireLeaseContainerQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct AcquireLeaseContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var leaseDuration: Int32
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var proposedLeaseId: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(
            leaseDuration: Int32,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            proposedLeaseId: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
        ) {
            self.leaseDuration = leaseDuration
            self.clientRequestId = clientRequestId
            self.proposedLeaseId = proposedLeaseId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReleaseLeaseContainerQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct ReleaseLeaseContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var leaseId: String
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(
            leaseId: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
        ) {
            self.leaseId = leaseId
            self.clientRequestId = clientRequestId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RenewLeaseContainerQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct RenewLeaseContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var leaseId: String
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(
            leaseId: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
        ) {
            self.leaseId = leaseId
            self.clientRequestId = clientRequestId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BreakLeaseContainerQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct BreakLeaseContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var leaseBreakPeriod: Int32?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            leaseBreakPeriod: Int32? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.leaseBreakPeriod = leaseBreakPeriod
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BreakLeaseContainerBlobQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct BreakLeaseContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseBreakPeriod: Int32?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseBreakPeriod: Int32? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseBreakPeriod = leaseBreakPeriod
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListContainersQuery: Hashable, Sendable, Form.Coded {
        public var prefix: String?
        public var marker: String?
        @Named("maxresults")
        public var maxResults: Int32?
        public var timeout: Int32?
        public var include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListContainersQuery.Include>?

        public init(
            prefix: String? = nil,
            marker: String? = nil,
            maxResults: Int32? = nil,
            timeout: Int32? = nil,
            include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListContainersQuery.Include>? = nil
        ) {
            self.prefix = prefix
            self.marker = marker
            self.maxResults = maxResults
            self.timeout = timeout
            self.include = include
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct ListContainersHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetLegalHoldQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?
        public var snapshot: String?
        @Named("versionid")
        public var versionId: String?

        public init(timeout: Int32? = nil, snapshot: String? = nil, versionId: String? = nil) {
            self.timeout = timeout
            self.snapshot = snapshot
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct SetLegalHoldHeaders: Hashable, HTTP.Header.Record {
        public var legalHold: Bool
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(legalHold: Bool, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.legalHold = legalHold
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResizeQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct ResizeHeaders: Hashable, HTTP.Header.Record {
        public var blobContentLength: Int64
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var encryptionScope: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?

        public init(
            blobContentLength: Int64,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.blobContentLength = blobContentLength
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetSequenceNumberQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct SetSequenceNumberHeaders: Hashable, HTTP.Header.Record {
        public var sequenceNumberAction: MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberHeaders.Values.SequenceNumberAction
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?
        public var blobSequenceNumber: Int64?

        public init(
            sequenceNumberAction: MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberHeaders.Values.SequenceNumberAction,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            blobSequenceNumber: Int64? = nil
        ) {
            self.sequenceNumberAction = sequenceNumberAction
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.blobSequenceNumber = blobSequenceNumber
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetTierQuery: Hashable, Sendable, Form.Coded {
        public var snapshot: String?
        @Named("versionid")
        public var versionId: String?
        public var timeout: Int32?

        public init(snapshot: String? = nil, versionId: String? = nil, timeout: Int32? = nil) {
            self.snapshot = snapshot
            self.versionId = versionId
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct SetTierHeaders: Hashable, HTTP.Header.Record {
        public var accessTier: MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.Values.AccessTier
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var rehydratePriority: MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.Values.RehydratePriority?
        public var leaseId: String?
        public var ifTags: String?

        public init(
            accessTier: MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.Values.AccessTier,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            rehydratePriority: MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.Values.RehydratePriority? = nil,
            leaseId: String? = nil,
            ifTags: String? = nil
        ) {
            self.accessTier = accessTier
            self.clientRequestId = clientRequestId
            self.rehydratePriority = rehydratePriority
            self.leaseId = leaseId
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetLayoutQuery: Hashable, Sendable, Form.Coded {
        public var snapshot: String?
        @Named("versionid")
        public var versionId: String?
        public var marker: String?
        @Named("maxresults")
        public var maxResults: Int32?
        public var timeout: Int32?

        public init(snapshot: String? = nil, versionId: String? = nil, marker: String? = nil, maxResults: Int32? = nil, timeout: Int32? = nil) {
            self.snapshot = snapshot
            self.versionId = versionId
            self.marker = marker
            self.maxResults = maxResults
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct GetLayoutHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var range: String?
        public var leaseId: String?
        public var ifTags: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifMatch: String?
        public var ifNoneMatch: String?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            range: String? = nil,
            leaseId: String? = nil,
            ifTags: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifMatch: String? = nil,
            ifNoneMatch: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.range = range
            self.leaseId = leaseId
            self.ifTags = ifTags
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifMatch = ifMatch
            self.ifNoneMatch = ifNoneMatch
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPageRangesQuery: Hashable, Sendable, Form.Coded {
        public var snapshot: String?
        public var timeout: Int32?
        public var marker: String?
        @Named("maxresults")
        public var maxResults: Int32?

        public init(snapshot: String? = nil, timeout: Int32? = nil, marker: String? = nil, maxResults: Int32? = nil) {
            self.snapshot = snapshot
            self.timeout = timeout
            self.marker = marker
            self.maxResults = maxResults
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct GetPageRangesHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var range: String?
        public var leaseId: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            range: String? = nil,
            leaseId: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.range = range
            self.leaseId = leaseId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AppendBlockQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct AppendBlockHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var leaseId: String?
        public var blobConditionMaxsize: Int64?
        public var blobConditionAppendpos: Int64?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var encryptionScope: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?
        public var structuredBody: String?
        public var structuredContentLength: Int64?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            leaseId: String? = nil,
            blobConditionMaxsize: Int64? = nil,
            blobConditionAppendpos: Int64? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            structuredBody: String? = nil,
            structuredContentLength: Int64? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.contentMd5 = contentMd5
            self.contentCrc64 = contentCrc64
            self.leaseId = leaseId
            self.blobConditionMaxsize = blobConditionMaxsize
            self.blobConditionAppendpos = blobConditionAppendpos
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.structuredBody = structuredBody
            self.structuredContentLength = structuredContentLength
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CommitBlockListQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct CommitBlockListHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var blobCacheControl: String?
        public var blobContentType: String?
        public var blobContentEncoding: String?
        public var blobContentLanguage: String?
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var leaseId: String?
        public var blobContentDisposition: String?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var encryptionScope: String?
        public var accessTier: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values.AccessTier?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?
        public var tags: String?
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values.ImmutabilityPolicyMode?
        public var legalHold: Bool?
        public var metadata: [String: String]

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            blobCacheControl: String? = nil,
            blobContentType: String? = nil,
            blobContentEncoding: String? = nil,
            blobContentLanguage: String? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            leaseId: String? = nil,
            blobContentDisposition: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            accessTier: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values.AccessTier? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            tags: String? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values.ImmutabilityPolicyMode? = nil,
            legalHold: Bool? = nil,
            metadata: [String: String] = [:]
        ) {
            self.clientRequestId = clientRequestId
            self.blobCacheControl = blobCacheControl
            self.blobContentType = blobContentType
            self.blobContentEncoding = blobContentEncoding
            self.blobContentLanguage = blobContentLanguage
            self.blobContentMd5 = blobContentMd5
            self.contentMd5 = contentMd5
            self.contentCrc64 = contentCrc64
            self.leaseId = leaseId
            self.blobContentDisposition = blobContentDisposition
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.accessTier = accessTier
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.tags = tags
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.legalHold = legalHold
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetMetadataContainerBlobQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct SetMetadataContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var encryptionScope: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?
        public var metadata: [String: String]

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            metadata: [String: String] = [:]
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Query2: Hashable, Sendable, Form.Coded {
        public var snapshot: String?
        public var timeout: Int32?

        public init(snapshot: String? = nil, timeout: Int32? = nil) {
            self.snapshot = snapshot
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct QueryHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct Query: Hashable, Sendable, XML.Coded {
        public let queryType: MicrosoftAzureStorageBlobContracts1.Request.Query.QueryType
        public var expression: String
        public var inputSerialization: Microsoft.Azure.Storage.Blob.QuerySerialization?
        public var outputSerialization: Microsoft.Azure.Storage.Blob.QuerySerialization?

        public init(expression: String, inputSerialization: Microsoft.Azure.Storage.Blob.QuerySerialization? = nil, outputSerialization: Microsoft.Azure.Storage.Blob.QuerySerialization? = nil) {
            self.expression = expression
            self.inputSerialization = inputSerialization
            self.outputSerialization = outputSerialization
            self.queryType = .sql
        }

        private init(
            queryType: MicrosoftAzureStorageBlobContracts1.Request.Query.QueryType,
            expression: String,
            inputSerialization: Microsoft.Azure.Storage.Blob.QuerySerialization?,
            outputSerialization: Microsoft.Azure.Storage.Blob.QuerySerialization?
        ) {
            self.queryType = queryType
            self.expression = expression
            self.inputSerialization = inputSerialization
            self.outputSerialization = outputSerialization
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetPropertiesContainerQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct SetPropertiesContainerHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var blobCacheControl: String?
        public var blobContentType: String?
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var blobContentEncoding: String?
        public var blobContentLanguage: String?
        public var leaseId: String?
        public var blobContentDisposition: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            blobCacheControl: String? = nil,
            blobContentType: String? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobContentEncoding: String? = nil,
            blobContentLanguage: String? = nil,
            leaseId: String? = nil,
            blobContentDisposition: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.blobCacheControl = blobCacheControl
            self.blobContentType = blobContentType
            self.blobContentMd5 = blobContentMd5
            self.blobContentEncoding = blobContentEncoding
            self.blobContentLanguage = blobContentLanguage
            self.leaseId = leaseId
            self.blobContentDisposition = blobContentDisposition
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SealQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct SealHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var blobConditionAppendpos: Int64?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            blobConditionAppendpos: Int64? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.blobConditionAppendpos = blobConditionAppendpos
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPageRangesDiffQuery: Hashable, Sendable, Form.Coded {
        public var snapshot: String?
        public var timeout: Int32?
        @Named("prevsnapshot")
        public var previousSnapshot: String?
        public var marker: String?
        @Named("maxresults")
        public var maxResults: Int32?

        public init(snapshot: String? = nil, timeout: Int32? = nil, previousSnapshot: String? = nil, marker: String? = nil, maxResults: Int32? = nil) {
            self.snapshot = snapshot
            self.timeout = timeout
            self.previousSnapshot = previousSnapshot
            self.marker = marker
            self.maxResults = maxResults
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct GetPageRangesDiffHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var previousSnapshotUrl: String?
        public var range: String?
        public var leaseId: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            previousSnapshotUrl: String? = nil,
            range: String? = nil,
            leaseId: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.previousSnapshotUrl = previousSnapshotUrl
            self.range = range
            self.leaseId = leaseId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateSnapshotQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct CreateSnapshotHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var encryptionScope: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?
        public var leaseId: String?
        public var metadata: [String: String]

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            leaseId: String? = nil,
            metadata: [String: String] = [:]
        ) {
            self.clientRequestId = clientRequestId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.leaseId = leaseId
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetTagsQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?
        @Named("versionid")
        public var versionId: String?

        public init(timeout: Int32? = nil, versionId: String? = nil) {
            self.timeout = timeout
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct SetTagsHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var ifTags: String?
        public var leaseId: String?
        public var blobIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobIfMatch: String?
        public var blobIfNoneMatch: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            ifTags: String? = nil,
            leaseId: String? = nil,
            blobIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobIfMatch: String? = nil,
            blobIfNoneMatch: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.contentMd5 = contentMd5
            self.contentCrc64 = contentCrc64
            self.ifTags = ifTags
            self.leaseId = leaseId
            self.blobIfModifiedSince = blobIfModifiedSince
            self.blobIfUnmodifiedSince = blobIfUnmodifiedSince
            self.blobIfMatch = blobIfMatch
            self.blobIfNoneMatch = blobIfNoneMatch
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct SetTags: Hashable, Sendable, XML.Coded {
        public var tagSet: [Microsoft.Azure.Storage.Blob.BlobTag]

        public init(tagSet: [Microsoft.Azure.Storage.Blob.BlobTag]) {
            self.tagSet = tagSet
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UndeleteQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct UndeleteHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountInfoQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct GetAccountInfoQueryHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTagsQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?
        public var snapshot: String?
        @Named("versionid")
        public var versionId: String?

        public init(timeout: Int32? = nil, snapshot: String? = nil, versionId: String? = nil) {
            self.timeout = timeout
            self.snapshot = snapshot
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct GetTagsHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var ifTags: String?
        public var blobIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobIfMatch: String?
        public var blobIfNoneMatch: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            ifTags: String? = nil,
            blobIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobIfMatch: String? = nil,
            blobIfNoneMatch: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.ifTags = ifTags
            self.blobIfModifiedSince = blobIfModifiedSince
            self.blobIfUnmodifiedSince = blobIfUnmodifiedSince
            self.blobIfMatch = blobIfMatch
            self.blobIfNoneMatch = blobIfNoneMatch
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListBlobsByHierarchyArrowQuery: Hashable, Sendable, Form.Coded {
        public var delimiter: String
        public var prefix: String?
        public var marker: String?
        @Named("maxresults")
        public var maxResults: Int32?
        public var include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowQuery.Include>?
        public var timeout: Int32?
        @Named("startFrom")
        public var startFrom: String?
        @Named("endBefore")
        public var endBefore: String?

        public init(
            delimiter: String,
            prefix: String? = nil,
            marker: String? = nil,
            maxResults: Int32? = nil,
            include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowQuery.Include>? = nil,
            timeout: Int32? = nil,
            startFrom: String? = nil,
            endBefore: String? = nil
        ) {
            self.delimiter = delimiter
            self.prefix = prefix
            self.marker = marker
            self.maxResults = maxResults
            self.include = include
            self.timeout = timeout
            self.startFrom = startFrom
            self.endBefore = endBefore
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct ListBlobsByHierarchyArrowHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RenameQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct RenameHeaders: Hashable, HTTP.Header.Record {
        public var sourceContainerName: String
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sourceLeaseId: String?

        public init(sourceContainerName: String, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, sourceLeaseId: String? = nil) {
            self.sourceContainerName = sourceContainerName
            self.clientRequestId = clientRequestId
            self.sourceLeaseId = sourceLeaseId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteContainerQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct DeleteContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListBlobsArrowQuery: Hashable, Sendable, Form.Coded {
        public var prefix: String?
        public var marker: String?
        @Named("maxresults")
        public var maxResults: Int32?
        public var include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowQuery.Include>?
        public var timeout: Int32?
        @Named("startFrom")
        public var startFrom: String?
        @Named("endBefore")
        public var endBefore: String?

        public init(
            prefix: String? = nil,
            marker: String? = nil,
            maxResults: Int32? = nil,
            include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowQuery.Include>? = nil,
            timeout: Int32? = nil,
            startFrom: String? = nil,
            endBefore: String? = nil
        ) {
            self.prefix = prefix
            self.marker = marker
            self.maxResults = maxResults
            self.include = include
            self.timeout = timeout
            self.startFrom = startFrom
            self.endBefore = endBefore
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct ListBlobsArrowHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetAccessPolicyQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct SetAccessPolicyHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var blobPublicAccess: MicrosoftAzureStorageBlobContracts1.Request.SetAccessPolicyHeaders.Values.BlobPublicAccess?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            blobPublicAccess: MicrosoftAzureStorageBlobContracts1.Request.SetAccessPolicyHeaders.Values.BlobPublicAccess? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.blobPublicAccess = blobPublicAccess
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SubmitBatchContainerQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct SubmitBatchContainerHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FindBlobsByTagsContainerQuery: Hashable, Sendable, Form.Coded {
        public var `where`: String
        public var timeout: Int32?
        public var marker: String?
        @Named("maxresults")
        public var maxResults: Int32?
        public var include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerQuery.Include>?

        public init(
            where: String,
            timeout: Int32? = nil,
            marker: String? = nil,
            maxResults: Int32? = nil,
            include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerQuery.Include>? = nil
        ) {
            self.`where` = `where`
            self.timeout = timeout
            self.marker = marker
            self.maxResults = maxResults
            self.include = include
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct FindBlobsByTagsContainerHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListBlobsByHierarchyQuery: Hashable, Sendable, Form.Coded {
        public var delimiter: String
        public var prefix: String?
        public var marker: String?
        @Named("maxresults")
        public var maxResults: Int32?
        public var include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyQuery.Include>?
        public var timeout: Int32?
        @Named("startFrom")
        public var startFrom: String?

        public init(
            delimiter: String,
            prefix: String? = nil,
            marker: String? = nil,
            maxResults: Int32? = nil,
            include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyQuery.Include>? = nil,
            timeout: Int32? = nil,
            startFrom: String? = nil
        ) {
            self.delimiter = delimiter
            self.prefix = prefix
            self.marker = marker
            self.maxResults = maxResults
            self.include = include
            self.timeout = timeout
            self.startFrom = startFrom
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct ListBlobsByHierarchyHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccessPolicyQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct GetAccessPolicyHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, leaseId: String? = nil) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListBlobsQuery: Hashable, Sendable, Form.Coded {
        public var prefix: String?
        public var marker: String?
        @Named("maxresults")
        public var maxResults: Int32?
        public var include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListBlobsQuery.Include>?
        public var timeout: Int32?
        @Named("startFrom")
        public var startFrom: String?

        public init(
            prefix: String? = nil,
            marker: String? = nil,
            maxResults: Int32? = nil,
            include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListBlobsQuery.Include>? = nil,
            timeout: Int32? = nil,
            startFrom: String? = nil
        ) {
            self.prefix = prefix
            self.marker = marker
            self.maxResults = maxResults
            self.include = include
            self.timeout = timeout
            self.startFrom = startFrom
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct ListBlobsHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountInfoContainerQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct GetAccountInfoContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetMetadataContainerQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct SetMetadataContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var metadata: [String: String]

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            metadata: [String: String] = [:]
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.ifModifiedSince = ifModifiedSince
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestoreQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct RestoreHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var deletedContainerName: String?
        public var deletedContainerVersion: String?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, deletedContainerName: String? = nil, deletedContainerVersion: String? = nil) {
            self.clientRequestId = clientRequestId
            self.deletedContainerName = deletedContainerName
            self.deletedContainerVersion = deletedContainerVersion
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateSessionQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct CreateSessionHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct CreateSession: Hashable, Sendable, XML.Coded {
        public let authenticationType: MicrosoftAzureStorageBlobContracts1.Request.CreateSession.AuthenticationType

        public init() {
            self.authenticationType = .hmac
        }

        private init(authenticationType: MicrosoftAzureStorageBlobContracts1.Request.CreateSession.AuthenticationType) {
            self.authenticationType = authenticationType
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var blobPublicAccess: MicrosoftAzureStorageBlobContracts1.Request.CreateHeaders.Values.BlobPublicAccess?
        public var defaultEncryptionScope: String?
        public var denyEncryptionScopeOverride: Bool?
        public var metadata: [String: String]

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            blobPublicAccess: MicrosoftAzureStorageBlobContracts1.Request.CreateHeaders.Values.BlobPublicAccess? = nil,
            defaultEncryptionScope: String? = nil,
            denyEncryptionScopeOverride: Bool? = nil,
            metadata: [String: String] = [:]
        ) {
            self.clientRequestId = clientRequestId
            self.blobPublicAccess = blobPublicAccess
            self.defaultEncryptionScope = defaultEncryptionScope
            self.denyEncryptionScopeOverride = denyEncryptionScopeOverride
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPropertiesQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct GetPropertiesQueryHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetPropertiesQuery2: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct SetPropertiesQueryHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct SetPropertiesQuery: Hashable, Sendable, XML.Coded {
        public var logging: Microsoft.Azure.Storage.Blob.Logging?
        public var hourMetrics: Microsoft.Azure.Storage.Blob.Metrics?
        public var minuteMetrics: Microsoft.Azure.Storage.Blob.Metrics?
        public var cors: [Microsoft.Azure.Storage.Blob.CorsRule]?
        public var defaultServiceVersion: String?
        public var deleteRetentionPolicy: Microsoft.Azure.Storage.Blob.RetentionPolicy?
        public var staticWebsite: Microsoft.Azure.Storage.Blob.StaticWebsite?

        public init(
            logging: Microsoft.Azure.Storage.Blob.Logging? = nil,
            hourMetrics: Microsoft.Azure.Storage.Blob.Metrics? = nil,
            minuteMetrics: Microsoft.Azure.Storage.Blob.Metrics? = nil,
            cors: [Microsoft.Azure.Storage.Blob.CorsRule]? = nil,
            defaultServiceVersion: String? = nil,
            deleteRetentionPolicy: Microsoft.Azure.Storage.Blob.RetentionPolicy? = nil,
            staticWebsite: Microsoft.Azure.Storage.Blob.StaticWebsite? = nil
        ) {
            self.logging = logging
            self.hourMetrics = hourMetrics
            self.minuteMetrics = minuteMetrics
            self.cors = cors
            self.defaultServiceVersion = defaultServiceVersion
            self.deleteRetentionPolicy = deleteRetentionPolicy
            self.staticWebsite = staticWebsite
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetStatisticsQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct GetStatisticsHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetUserDelegationKeyQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct GetUserDelegationKeyHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct GetUserDelegationKey: Hashable, Sendable, XML.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var delegatedUserTid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, delegatedUserTid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.start = start
            self.expiry = expiry
            self.delegatedUserTid = delegatedUserTid
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPropertiesContainerQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct GetPropertiesContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, leaseId: String? = nil) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DownloadQuery: Hashable, Sendable, Form.Coded {
        public var snapshot: String?
        @Named("versionid")
        public var versionId: String?
        public var timeout: Int32?

        public init(snapshot: String? = nil, versionId: String? = nil, timeout: Int32? = nil) {
            self.snapshot = snapshot
            self.versionId = versionId
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct DownloadHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var range: String?
        public var leaseId: String?
        public var rangeGetContentMd5: Bool?
        public var rangeGetContentCrc64: Bool?
        public var structuredBody: String?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var ifTags: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            range: String? = nil,
            leaseId: String? = nil,
            rangeGetContentMd5: Bool? = nil,
            rangeGetContentCrc64: Bool? = nil,
            structuredBody: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            ifTags: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.range = range
            self.leaseId = leaseId
            self.rangeGetContentMd5 = rangeGetContentMd5
            self.rangeGetContentCrc64 = rangeGetContentCrc64
            self.structuredBody = structuredBody
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.ifTags = ifTags
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CopyFromUrlQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct CopyFromUrlHeaders: Hashable, HTTP.Header.Record {
        public var copySource: String
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var accessTier: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.AccessTier?
        public var sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var sourceIfMatch: String?
        public var sourceIfNoneMatch: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?
        public var leaseId: String?
        public var sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var tags: String?
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.ImmutabilityPolicyMode?
        public var legalHold: Bool?
        public var copySourceAuthorization: String?
        public var encryptionScope: String?
        public var copySourceTagOption: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.CopySourceTagOption?
        public var fileRequestIntent: String?
        public var metadata: [String: String]

        public init(
            copySource: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accessTier: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.AccessTier? = nil,
            sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfMatch: String? = nil,
            sourceIfNoneMatch: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            leaseId: String? = nil,
            sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            tags: String? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.ImmutabilityPolicyMode? = nil,
            legalHold: Bool? = nil,
            copySourceAuthorization: String? = nil,
            encryptionScope: String? = nil,
            copySourceTagOption: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.CopySourceTagOption? = nil,
            fileRequestIntent: String? = nil,
            metadata: [String: String] = [:]
        ) {
            self.copySource = copySource
            self.clientRequestId = clientRequestId
            self.accessTier = accessTier
            self.sourceIfModifiedSince = sourceIfModifiedSince
            self.sourceIfUnmodifiedSince = sourceIfUnmodifiedSince
            self.sourceIfMatch = sourceIfMatch
            self.sourceIfNoneMatch = sourceIfNoneMatch
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.leaseId = leaseId
            self.sourceContentMd5 = sourceContentMd5
            self.tags = tags
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.legalHold = legalHold
            self.copySourceAuthorization = copySourceAuthorization
            self.encryptionScope = encryptionScope
            self.copySourceTagOption = copySourceTagOption
            self.fileRequestIntent = fileRequestIntent
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteContainerBlobQuery: Hashable, Sendable, Form.Coded {
        public var snapshot: String?
        @Named("versionid")
        public var versionId: String?
        public var timeout: Int32?
        @Named("deletetype")
        public var deleteType: String?

        public init(snapshot: String? = nil, versionId: String? = nil, timeout: Int32? = nil, deleteType: String? = nil) {
            self.snapshot = snapshot
            self.versionId = versionId
            self.timeout = timeout
            self.deleteType = deleteType
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct DeleteContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var deleteSnapshots: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobHeaders.Values.DeleteSnapshots?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?
        public var accessTierIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var accessTierIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            deleteSnapshots: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobHeaders.Values.DeleteSnapshots? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            accessTierIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accessTierIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.deleteSnapshots = deleteSnapshots
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.accessTierIfModifiedSince = accessTierIfModifiedSince
            self.accessTierIfUnmodifiedSince = accessTierIfUnmodifiedSince
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPropertiesContainerBlobQuery: Hashable, Sendable, Form.Coded {
        public var snapshot: String?
        @Named("versionid")
        public var versionId: String?
        public var timeout: Int32?

        public init(snapshot: String? = nil, versionId: String? = nil, timeout: Int32? = nil) {
            self.snapshot = snapshot
            self.versionId = versionId
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct GetPropertiesContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UploadBlockBlobFromUrlQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct UploadBlockBlobFromUrlHeaders: Hashable, HTTP.Header.Record {
        public var copySource: String
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var blobContentType: String?
        public var blobContentEncoding: String?
        public var blobContentLanguage: String?
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var blobCacheControl: String?
        public var leaseId: String?
        public var blobContentDisposition: String?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var encryptionScope: String?
        public var accessTier: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values.AccessTier?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?
        public var sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var sourceIfMatch: String?
        public var sourceIfNoneMatch: String?
        public var sourceIfTags: String?
        public var sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var tags: String?
        public var copySourceBlobProperties: Bool?
        public var copySourceAuthorization: String?
        public var copySourceTagOption: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values.CopySourceTagOption?
        public var fileRequestIntent: String?
        public var sourceEncryptionKey: String?
        public var sourceEncryptionKeySha256: String?
        public var sourceEncryptionAlgorithm: String?
        public var metadata: [String: String]

        @inline(never)
        public init(
            copySource: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobContentType: String? = nil,
            blobContentEncoding: String? = nil,
            blobContentLanguage: String? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobCacheControl: String? = nil,
            leaseId: String? = nil,
            blobContentDisposition: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            accessTier: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values.AccessTier? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfMatch: String? = nil,
            sourceIfNoneMatch: String? = nil,
            sourceIfTags: String? = nil,
            sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            tags: String? = nil,
            copySourceBlobProperties: Bool? = nil,
            copySourceAuthorization: String? = nil,
            copySourceTagOption: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values.CopySourceTagOption? = nil,
            fileRequestIntent: String? = nil,
            sourceEncryptionKey: String? = nil,
            sourceEncryptionKeySha256: String? = nil,
            sourceEncryptionAlgorithm: String? = nil,
            metadata: [String: String] = [:]
        ) {
            self.copySource = copySource
            self.clientRequestId = clientRequestId
            self.contentMd5 = contentMd5
            self.blobContentType = blobContentType
            self.blobContentEncoding = blobContentEncoding
            self.blobContentLanguage = blobContentLanguage
            self.blobContentMd5 = blobContentMd5
            self.blobCacheControl = blobCacheControl
            self.leaseId = leaseId
            self.blobContentDisposition = blobContentDisposition
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.accessTier = accessTier
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.sourceIfModifiedSince = sourceIfModifiedSince
            self.sourceIfUnmodifiedSince = sourceIfUnmodifiedSince
            self.sourceIfMatch = sourceIfMatch
            self.sourceIfNoneMatch = sourceIfNoneMatch
            self.sourceIfTags = sourceIfTags
            self.sourceContentMd5 = sourceContentMd5
            self.tags = tags
            self.copySourceBlobProperties = copySourceBlobProperties
            self.copySourceAuthorization = copySourceAuthorization
            self.copySourceTagOption = copySourceTagOption
            self.fileRequestIntent = fileRequestIntent
            self.sourceEncryptionKey = sourceEncryptionKey
            self.sourceEncryptionKeySha256 = sourceEncryptionKeySha256
            self.sourceEncryptionAlgorithm = sourceEncryptionAlgorithm
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreatePageBlobQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct CreatePageBlobHeaders: Hashable, HTTP.Header.Record {
        public var blobContentLength: Int64
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var blobContentType: String?
        public var blobContentEncoding: String?
        public var blobContentLanguage: String?
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var blobCacheControl: String?
        public var leaseId: String?
        public var blobContentDisposition: String?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var encryptionScope: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?
        public var tags: String?
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values.ImmutabilityPolicyMode?
        public var legalHold: Bool?
        public var accessTier: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values.AccessTier?
        public var blobSequenceNumber: Int64?
        public var metadata: [String: String]

        public init(
            blobContentLength: Int64,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            blobContentType: String? = nil,
            blobContentEncoding: String? = nil,
            blobContentLanguage: String? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobCacheControl: String? = nil,
            leaseId: String? = nil,
            blobContentDisposition: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            tags: String? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values.ImmutabilityPolicyMode? = nil,
            legalHold: Bool? = nil,
            accessTier: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values.AccessTier? = nil,
            blobSequenceNumber: Int64? = nil,
            metadata: [String: String] = [:]
        ) {
            self.blobContentLength = blobContentLength
            self.clientRequestId = clientRequestId
            self.blobContentType = blobContentType
            self.blobContentEncoding = blobContentEncoding
            self.blobContentLanguage = blobContentLanguage
            self.blobContentMd5 = blobContentMd5
            self.blobCacheControl = blobCacheControl
            self.leaseId = leaseId
            self.blobContentDisposition = blobContentDisposition
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.tags = tags
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.legalHold = legalHold
            self.accessTier = accessTier
            self.blobSequenceNumber = blobSequenceNumber
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StartCopyFromUrlQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct StartCopyFromUrlHeaders: Hashable, HTTP.Header.Record {
        public var copySource: String
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var accessTier: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.AccessTier?
        public var rehydratePriority: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.RehydratePriority?
        public var sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var sourceIfMatch: String?
        public var sourceIfNoneMatch: String?
        public var sourceIfTags: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?
        public var leaseId: String?
        public var tags: String?
        public var sealBlob: Bool?
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.ImmutabilityPolicyMode?
        public var legalHold: Bool?
        public var metadata: [String: String]

        public init(
            copySource: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accessTier: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.AccessTier? = nil,
            rehydratePriority: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.RehydratePriority? = nil,
            sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfMatch: String? = nil,
            sourceIfNoneMatch: String? = nil,
            sourceIfTags: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            leaseId: String? = nil,
            tags: String? = nil,
            sealBlob: Bool? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.ImmutabilityPolicyMode? = nil,
            legalHold: Bool? = nil,
            metadata: [String: String] = [:]
        ) {
            self.copySource = copySource
            self.clientRequestId = clientRequestId
            self.accessTier = accessTier
            self.rehydratePriority = rehydratePriority
            self.sourceIfModifiedSince = sourceIfModifiedSince
            self.sourceIfUnmodifiedSince = sourceIfUnmodifiedSince
            self.sourceIfMatch = sourceIfMatch
            self.sourceIfNoneMatch = sourceIfNoneMatch
            self.sourceIfTags = sourceIfTags
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.leaseId = leaseId
            self.tags = tags
            self.sealBlob = sealBlob
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.legalHold = legalHold
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateAppendBlobQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct CreateAppendBlobHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var blobContentType: String?
        public var blobContentEncoding: String?
        public var blobContentLanguage: String?
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var blobCacheControl: String?
        public var leaseId: String?
        public var blobContentDisposition: String?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var encryptionScope: String?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?
        public var tags: String?
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders.Values.ImmutabilityPolicyMode?
        public var legalHold: Bool?
        public var metadata: [String: String]

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            blobContentType: String? = nil,
            blobContentEncoding: String? = nil,
            blobContentLanguage: String? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobCacheControl: String? = nil,
            leaseId: String? = nil,
            blobContentDisposition: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            tags: String? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders.Values.ImmutabilityPolicyMode? = nil,
            legalHold: Bool? = nil,
            metadata: [String: String] = [:]
        ) {
            self.clientRequestId = clientRequestId
            self.blobContentType = blobContentType
            self.blobContentEncoding = blobContentEncoding
            self.blobContentLanguage = blobContentLanguage
            self.blobContentMd5 = blobContentMd5
            self.blobCacheControl = blobCacheControl
            self.leaseId = leaseId
            self.blobContentDisposition = blobContentDisposition
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.tags = tags
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.legalHold = legalHold
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UploadBlockBlobQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Int32?

        public init(timeout: Int32? = nil) {
            self.timeout = timeout
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request {
    public struct UploadBlockBlobHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var blobContentType: String?
        public var blobContentEncoding: String?
        public var blobContentLanguage: String?
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var blobCacheControl: String?
        public var leaseId: String?
        public var blobContentDisposition: String?
        public var encryptionKey: String?
        public var encryptionKeySha256: String?
        public var encryptionAlgorithm: String?
        public var encryptionScope: String?
        public var accessTier: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values.AccessTier?
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var ifNoneMatch: String?
        public var ifMatch: String?
        public var ifTags: String?
        public var tags: String?
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values.ImmutabilityPolicyMode?
        public var legalHold: Bool?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var structuredBody: String?
        public var structuredContentLength: Int64?
        public var metadata: [String: String]

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobContentType: String? = nil,
            blobContentEncoding: String? = nil,
            blobContentLanguage: String? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobCacheControl: String? = nil,
            leaseId: String? = nil,
            blobContentDisposition: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            accessTier: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values.AccessTier? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            tags: String? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values.ImmutabilityPolicyMode? = nil,
            legalHold: Bool? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            structuredBody: String? = nil,
            structuredContentLength: Int64? = nil,
            metadata: [String: String] = [:]
        ) {
            self.clientRequestId = clientRequestId
            self.contentMd5 = contentMd5
            self.blobContentType = blobContentType
            self.blobContentEncoding = blobContentEncoding
            self.blobContentLanguage = blobContentLanguage
            self.blobContentMd5 = blobContentMd5
            self.blobCacheControl = blobCacheControl
            self.leaseId = leaseId
            self.blobContentDisposition = blobContentDisposition
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.accessTier = accessTier
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.tags = tags
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.legalHold = legalHold
            self.contentCrc64 = contentCrc64
            self.structuredBody = structuredBody
            self.structuredContentLength = structuredContentLength
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders.Values.XMsPageWrite {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders.Values {
    public enum XMsPageWrite: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case update
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "copySource": copySource as Any,
                "sourceRange": sourceRange as Any,
                "range": range as Any,
                "clientRequestId": clientRequestId as Any,
                "sourceContentMd5": sourceContentMd5 as Any,
                "sourceContentCrc64": sourceContentCrc64 as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "leaseId": leaseId as Any,
                "ifSequenceNumberLe": ifSequenceNumberLe as Any,
                "ifSequenceNumberLt": ifSequenceNumberLt as Any,
                "ifSequenceNumberEq": ifSequenceNumberEq as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "sourceIfModifiedSince": sourceIfModifiedSince as Any,
                "sourceIfUnmodifiedSince": sourceIfUnmodifiedSince as Any,
                "sourceIfMatch": sourceIfMatch as Any,
                "sourceIfNoneMatch": sourceIfNoneMatch as Any,
                "copySourceAuthorization": copySourceAuthorization.map { _ in "hidden" } as Any,
                "fileRequestIntent": fileRequestIntent as Any,
                "sourceEncryptionKey": sourceEncryptionKey.map { _ in "hidden" } as Any,
                "sourceEncryptionKeySha256": sourceEncryptionKeySha256 as Any,
                "sourceEncryptionAlgorithm": sourceEncryptionAlgorithm as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "x-ms-copy-source",
            "x-ms-source-range",
            "x-ms-source-content-md5",
            "x-ms-source-content-crc64",
            "Range",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "x-ms-encryption-scope",
            "x-ms-lease-id",
            "x-ms-if-sequence-number-le",
            "x-ms-if-sequence-number-lt",
            "x-ms-if-sequence-number-eq",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
            "x-ms-source-if-modified-since",
            "x-ms-source-if-unmodified-since",
            "x-ms-source-if-match",
            "x-ms-source-if-none-match",
            "x-ms-copy-source-authorization",
            "x-ms-file-request-intent",
            "x-ms-page-write",
            "x-ms-source-encryption-key",
            "x-ms-source-encryption-key-sha256",
            "x-ms-source-encryption-algorithm",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            copySource: values.copySource,
            sourceRange: values.sourceRange,
            range: values.range,
            clientRequestId: values.clientRequestId,
            sourceContentMd5: values.sourceContentMd5,
            sourceContentCrc64: values.sourceContentCrc64,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            encryptionScope: values.encryptionScope,
            leaseId: values.leaseId,
            ifSequenceNumberLe: values.ifSequenceNumberLe,
            ifSequenceNumberLt: values.ifSequenceNumberLt,
            ifSequenceNumberEq: values.ifSequenceNumberEq,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags,
            sourceIfModifiedSince: values.sourceIfModifiedSince,
            sourceIfUnmodifiedSince: values.sourceIfUnmodifiedSince,
            sourceIfMatch: values.sourceIfMatch,
            sourceIfNoneMatch: values.sourceIfNoneMatch,
            copySourceAuthorization: values.copySourceAuthorization,
            fileRequestIntent: values.fileRequestIntent,
            sourceEncryptionKey: values.sourceEncryptionKey,
            sourceEncryptionKeySha256: values.sourceEncryptionKeySha256,
            sourceEncryptionAlgorithm: values.sourceEncryptionAlgorithm
        )
    }

    public var values: Values {
        .init(
            copySource: copySource,
            sourceRange: sourceRange,
            range: range,
            clientRequestId: clientRequestId,
            sourceContentMd5: sourceContentMd5,
            sourceContentCrc64: sourceContentCrc64,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            encryptionScope: encryptionScope,
            leaseId: leaseId,
            ifSequenceNumberLe: ifSequenceNumberLe,
            ifSequenceNumberLt: ifSequenceNumberLt,
            ifSequenceNumberEq: ifSequenceNumberEq,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags,
            sourceIfModifiedSince: sourceIfModifiedSince,
            sourceIfUnmodifiedSince: sourceIfUnmodifiedSince,
            sourceIfMatch: sourceIfMatch,
            sourceIfNoneMatch: sourceIfNoneMatch,
            copySourceAuthorization: copySourceAuthorization,
            fileRequestIntent: fileRequestIntent,
            sourceEncryptionKey: sourceEncryptionKey,
            sourceEncryptionKeySha256: sourceEncryptionKeySha256,
            sourceEncryptionAlgorithm: sourceEncryptionAlgorithm
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-copy-source")
        public var copySource: String
        @Named("x-ms-source-range")
        public var sourceRange: String
        @Named("Range")
        public var range: String
        @Named("x-ms-page-write")
        public let pageWrite: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders.Values.XMsPageWrite
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-source-content-md5")
        public var sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-source-content-crc64")
        public var sourceContentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-if-sequence-number-le")
        public var ifSequenceNumberLe: Int64?
        @Named("x-ms-if-sequence-number-lt")
        public var ifSequenceNumberLt: Int64?
        @Named("x-ms-if-sequence-number-eq")
        public var ifSequenceNumberEq: Int64?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("x-ms-source-if-modified-since")
        public var sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-source-if-unmodified-since")
        public var sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-source-if-match")
        public var sourceIfMatch: String?
        @Named("x-ms-source-if-none-match")
        public var sourceIfNoneMatch: String?
        @Named("x-ms-copy-source-authorization")
        public var copySourceAuthorization: String?
        @Named("x-ms-file-request-intent")
        public var fileRequestIntent: String?
        @Named("x-ms-source-encryption-key")
        public var sourceEncryptionKey: String?
        @Named("x-ms-source-encryption-key-sha256")
        public var sourceEncryptionKeySha256: String?
        @Named("x-ms-source-encryption-algorithm")
        public var sourceEncryptionAlgorithm: String?

        public init(
            copySource: String,
            sourceRange: String,
            range: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            sourceContentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            leaseId: String? = nil,
            ifSequenceNumberLe: Int64? = nil,
            ifSequenceNumberLt: Int64? = nil,
            ifSequenceNumberEq: Int64? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfMatch: String? = nil,
            sourceIfNoneMatch: String? = nil,
            copySourceAuthorization: String? = nil,
            fileRequestIntent: String? = nil,
            sourceEncryptionKey: String? = nil,
            sourceEncryptionKeySha256: String? = nil,
            sourceEncryptionAlgorithm: String? = nil
        ) {
            self.copySource = copySource
            self.sourceRange = sourceRange
            self.range = range
            self.clientRequestId = clientRequestId
            self.sourceContentMd5 = sourceContentMd5
            self.sourceContentCrc64 = sourceContentCrc64
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.leaseId = leaseId
            self.ifSequenceNumberLe = ifSequenceNumberLe
            self.ifSequenceNumberLt = ifSequenceNumberLt
            self.ifSequenceNumberEq = ifSequenceNumberEq
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.sourceIfModifiedSince = sourceIfModifiedSince
            self.sourceIfUnmodifiedSince = sourceIfUnmodifiedSince
            self.sourceIfMatch = sourceIfMatch
            self.sourceIfNoneMatch = sourceIfNoneMatch
            self.copySourceAuthorization = copySourceAuthorization
            self.fileRequestIntent = fileRequestIntent
            self.sourceEncryptionKey = sourceEncryptionKey
            self.sourceEncryptionKeySha256 = sourceEncryptionKeySha256
            self.sourceEncryptionAlgorithm = sourceEncryptionAlgorithm
            self.pageWrite = .update
        }

        private init(
            copySource: String,
            sourceRange: String,
            range: String,
            pageWrite: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders.Values.XMsPageWrite,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes?,
            sourceContentCrc64: IETF.RFC.`4648`.Base64.Bytes?,
            encryptionKey: String?,
            encryptionKeySha256: String?,
            encryptionAlgorithm: String?,
            encryptionScope: String?,
            leaseId: String?,
            ifSequenceNumberLe: Int64?,
            ifSequenceNumberLt: Int64?,
            ifSequenceNumberEq: Int64?,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?,
            ifNoneMatch: String?,
            ifMatch: String?,
            ifTags: String?,
            sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?,
            sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?,
            sourceIfMatch: String?,
            sourceIfNoneMatch: String?,
            copySourceAuthorization: String?,
            fileRequestIntent: String?,
            sourceEncryptionKey: String?,
            sourceEncryptionKeySha256: String?,
            sourceEncryptionAlgorithm: String?
        ) {
            self.copySource = copySource
            self.sourceRange = sourceRange
            self.range = range
            self.pageWrite = pageWrite
            self.clientRequestId = clientRequestId
            self.sourceContentMd5 = sourceContentMd5
            self.sourceContentCrc64 = sourceContentCrc64
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.leaseId = leaseId
            self.ifSequenceNumberLe = ifSequenceNumberLe
            self.ifSequenceNumberLt = ifSequenceNumberLt
            self.ifSequenceNumberEq = ifSequenceNumberEq
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.sourceIfModifiedSince = sourceIfModifiedSince
            self.sourceIfUnmodifiedSince = sourceIfUnmodifiedSince
            self.sourceIfMatch = sourceIfMatch
            self.sourceIfNoneMatch = sourceIfNoneMatch
            self.copySourceAuthorization = copySourceAuthorization
            self.fileRequestIntent = fileRequestIntent
            self.sourceEncryptionKey = sourceEncryptionKey
            self.sourceEncryptionKeySha256 = sourceEncryptionKeySha256
            self.sourceEncryptionAlgorithm = sourceEncryptionAlgorithm
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "copySource": copySource as Any,
                "sourceRange": sourceRange as Any,
                "range": range as Any,
                "clientRequestId": clientRequestId as Any,
                "sourceContentMd5": sourceContentMd5 as Any,
                "sourceContentCrc64": sourceContentCrc64 as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "leaseId": leaseId as Any,
                "ifSequenceNumberLe": ifSequenceNumberLe as Any,
                "ifSequenceNumberLt": ifSequenceNumberLt as Any,
                "ifSequenceNumberEq": ifSequenceNumberEq as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "sourceIfModifiedSince": sourceIfModifiedSince as Any,
                "sourceIfUnmodifiedSince": sourceIfUnmodifiedSince as Any,
                "sourceIfMatch": sourceIfMatch as Any,
                "sourceIfNoneMatch": sourceIfNoneMatch as Any,
                "copySourceAuthorization": copySourceAuthorization.map { _ in "hidden" } as Any,
                "fileRequestIntent": fileRequestIntent as Any,
                "sourceEncryptionKey": sourceEncryptionKey.map { _ in "hidden" } as Any,
                "sourceEncryptionKeySha256": sourceEncryptionKeySha256 as Any,
                "sourceEncryptionAlgorithm": sourceEncryptionAlgorithm as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerBlobHeaders {
    public static var names: [String] {
        ["x-ms-client-request-id", "x-ms-lease-id", "x-ms-proposed-lease-id", "If-Modified-Since", "If-Unmodified-Since", "If-None-Match", "If-Match", "x-ms-if-tags"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            leaseId: values.leaseId,
            proposedLeaseId: values.proposedLeaseId,
            clientRequestId: values.clientRequestId,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags
        )
    }

    public var values: Values {
        .init(
            leaseId: leaseId,
            proposedLeaseId: proposedLeaseId,
            clientRequestId: clientRequestId,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-lease-id")
        public var leaseId: String
        @Named("x-ms-proposed-lease-id")
        public var proposedLeaseId: String
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?

        public init(
            leaseId: String,
            proposedLeaseId: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.leaseId = leaseId
            self.proposedLeaseId = proposedLeaseId
            self.clientRequestId = clientRequestId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchQueryHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQuery.Include {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case versions
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQueryHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "copySource": copySource as Any,
                "clientRequestId": clientRequestId as Any,
                "sourceRange": sourceRange as Any,
                "sourceContentMd5": sourceContentMd5 as Any,
                "sourceContentCrc64": sourceContentCrc64 as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "leaseId": leaseId as Any,
                "sourceIfModifiedSince": sourceIfModifiedSince as Any,
                "sourceIfUnmodifiedSince": sourceIfUnmodifiedSince as Any,
                "sourceIfMatch": sourceIfMatch as Any,
                "sourceIfNoneMatch": sourceIfNoneMatch as Any,
                "copySourceAuthorization": copySourceAuthorization.map { _ in "hidden" } as Any,
                "fileRequestIntent": fileRequestIntent as Any,
                "sourceEncryptionKey": sourceEncryptionKey.map { _ in "hidden" } as Any,
                "sourceEncryptionKeySha256": sourceEncryptionKeySha256 as Any,
                "sourceEncryptionAlgorithm": sourceEncryptionAlgorithm as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "x-ms-copy-source",
            "x-ms-source-range",
            "x-ms-source-content-md5",
            "x-ms-source-content-crc64",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "x-ms-encryption-scope",
            "x-ms-lease-id",
            "x-ms-source-if-modified-since",
            "x-ms-source-if-unmodified-since",
            "x-ms-source-if-match",
            "x-ms-source-if-none-match",
            "x-ms-copy-source-authorization",
            "x-ms-file-request-intent",
            "x-ms-source-encryption-key",
            "x-ms-source-encryption-key-sha256",
            "x-ms-source-encryption-algorithm",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            copySource: values.copySource,
            clientRequestId: values.clientRequestId,
            sourceRange: values.sourceRange,
            sourceContentMd5: values.sourceContentMd5,
            sourceContentCrc64: values.sourceContentCrc64,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            encryptionScope: values.encryptionScope,
            leaseId: values.leaseId,
            sourceIfModifiedSince: values.sourceIfModifiedSince,
            sourceIfUnmodifiedSince: values.sourceIfUnmodifiedSince,
            sourceIfMatch: values.sourceIfMatch,
            sourceIfNoneMatch: values.sourceIfNoneMatch,
            copySourceAuthorization: values.copySourceAuthorization,
            fileRequestIntent: values.fileRequestIntent,
            sourceEncryptionKey: values.sourceEncryptionKey,
            sourceEncryptionKeySha256: values.sourceEncryptionKeySha256,
            sourceEncryptionAlgorithm: values.sourceEncryptionAlgorithm
        )
    }

    public var values: Values {
        .init(
            copySource: copySource,
            clientRequestId: clientRequestId,
            sourceRange: sourceRange,
            sourceContentMd5: sourceContentMd5,
            sourceContentCrc64: sourceContentCrc64,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            encryptionScope: encryptionScope,
            leaseId: leaseId,
            sourceIfModifiedSince: sourceIfModifiedSince,
            sourceIfUnmodifiedSince: sourceIfUnmodifiedSince,
            sourceIfMatch: sourceIfMatch,
            sourceIfNoneMatch: sourceIfNoneMatch,
            copySourceAuthorization: copySourceAuthorization,
            fileRequestIntent: fileRequestIntent,
            sourceEncryptionKey: sourceEncryptionKey,
            sourceEncryptionKeySha256: sourceEncryptionKeySha256,
            sourceEncryptionAlgorithm: sourceEncryptionAlgorithm
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-copy-source")
        public var copySource: String
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-source-range")
        public var sourceRange: String?
        @Named("x-ms-source-content-md5")
        public var sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-source-content-crc64")
        public var sourceContentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-source-if-modified-since")
        public var sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-source-if-unmodified-since")
        public var sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-source-if-match")
        public var sourceIfMatch: String?
        @Named("x-ms-source-if-none-match")
        public var sourceIfNoneMatch: String?
        @Named("x-ms-copy-source-authorization")
        public var copySourceAuthorization: String?
        @Named("x-ms-file-request-intent")
        public var fileRequestIntent: String?
        @Named("x-ms-source-encryption-key")
        public var sourceEncryptionKey: String?
        @Named("x-ms-source-encryption-key-sha256")
        public var sourceEncryptionKeySha256: String?
        @Named("x-ms-source-encryption-algorithm")
        public var sourceEncryptionAlgorithm: String?

        public init(
            copySource: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceRange: String? = nil,
            sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            sourceContentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            leaseId: String? = nil,
            sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfMatch: String? = nil,
            sourceIfNoneMatch: String? = nil,
            copySourceAuthorization: String? = nil,
            fileRequestIntent: String? = nil,
            sourceEncryptionKey: String? = nil,
            sourceEncryptionKeySha256: String? = nil,
            sourceEncryptionAlgorithm: String? = nil
        ) {
            self.copySource = copySource
            self.clientRequestId = clientRequestId
            self.sourceRange = sourceRange
            self.sourceContentMd5 = sourceContentMd5
            self.sourceContentCrc64 = sourceContentCrc64
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.leaseId = leaseId
            self.sourceIfModifiedSince = sourceIfModifiedSince
            self.sourceIfUnmodifiedSince = sourceIfUnmodifiedSince
            self.sourceIfMatch = sourceIfMatch
            self.sourceIfNoneMatch = sourceIfNoneMatch
            self.copySourceAuthorization = copySourceAuthorization
            self.fileRequestIntent = fileRequestIntent
            self.sourceEncryptionKey = sourceEncryptionKey
            self.sourceEncryptionKeySha256 = sourceEncryptionKeySha256
            self.sourceEncryptionAlgorithm = sourceEncryptionAlgorithm
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "copySource": copySource as Any,
                "clientRequestId": clientRequestId as Any,
                "sourceRange": sourceRange as Any,
                "sourceContentMd5": sourceContentMd5 as Any,
                "sourceContentCrc64": sourceContentCrc64 as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "leaseId": leaseId as Any,
                "sourceIfModifiedSince": sourceIfModifiedSince as Any,
                "sourceIfUnmodifiedSince": sourceIfUnmodifiedSince as Any,
                "sourceIfMatch": sourceIfMatch as Any,
                "sourceIfNoneMatch": sourceIfNoneMatch as Any,
                "copySourceAuthorization": copySourceAuthorization.map { _ in "hidden" } as Any,
                "fileRequestIntent": fileRequestIntent as Any,
                "sourceEncryptionKey": sourceEncryptionKey.map { _ in "hidden" } as Any,
                "sourceEncryptionKeySha256": sourceEncryptionKeySha256 as Any,
                "sourceEncryptionAlgorithm": sourceEncryptionAlgorithm as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.AbortCopyFromUrlHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-lease-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId, leaseId: values.leaseId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId, leaseId: leaseId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.AbortCopyFromUrlHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, leaseId: String? = nil) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerBlobHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerBlobHeaders {
    public static var names: [String] {
        ["x-ms-client-request-id", "x-ms-lease-duration", "x-ms-proposed-lease-id", "If-Modified-Since", "If-Unmodified-Since", "If-None-Match", "If-Match", "x-ms-if-tags"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            leaseDuration: values.leaseDuration,
            clientRequestId: values.clientRequestId,
            proposedLeaseId: values.proposedLeaseId,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags
        )
    }

    public var values: Values {
        .init(
            leaseDuration: leaseDuration,
            clientRequestId: clientRequestId,
            proposedLeaseId: proposedLeaseId,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-lease-duration")
        public var leaseDuration: Int32
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-proposed-lease-id")
        public var proposedLeaseId: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?

        public init(
            leaseDuration: Int32,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            proposedLeaseId: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.leaseDuration = leaseDuration
            self.clientRequestId = clientRequestId
            self.proposedLeaseId = proposedLeaseId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerBlobHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-lease-id", "If-Modified-Since", "If-Unmodified-Since", "If-None-Match", "If-Match", "x-ms-if-tags"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            leaseId: values.leaseId,
            clientRequestId: values.clientRequestId,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags
        )
    }

    public var values: Values {
        .init(leaseId: leaseId, clientRequestId: clientRequestId, ifModifiedSince: ifModifiedSince, ifUnmodifiedSince: ifUnmodifiedSince, ifNoneMatch: ifNoneMatch, ifMatch: ifMatch, ifTags: ifTags)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-lease-id")
        public var leaseId: String
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?

        public init(
            leaseId: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.leaseId = leaseId
            self.clientRequestId = clientRequestId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerBlobHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-lease-id", "If-Modified-Since", "If-Unmodified-Since", "If-None-Match", "If-Match", "x-ms-if-tags"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            leaseId: values.leaseId,
            clientRequestId: values.clientRequestId,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags
        )
    }

    public var values: Values {
        .init(leaseId: leaseId, clientRequestId: clientRequestId, ifModifiedSince: ifModifiedSince, ifUnmodifiedSince: ifUnmodifiedSince, ifNoneMatch: ifNoneMatch, ifMatch: ifMatch, ifTags: ifTags)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-lease-id")
        public var leaseId: String
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?

        public init(
            leaseId: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.leaseId = leaseId
            self.clientRequestId = clientRequestId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders.Values.XMsPageWrite {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders.Values {
    public enum XMsPageWrite: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case update
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "range": range as Any,
                "clientRequestId": clientRequestId as Any,
                "contentMd5": contentMd5 as Any,
                "contentCrc64": contentCrc64 as Any,
                "leaseId": leaseId as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "ifSequenceNumberLe": ifSequenceNumberLe as Any,
                "ifSequenceNumberLt": ifSequenceNumberLt as Any,
                "ifSequenceNumberEq": ifSequenceNumberEq as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "structuredBody": structuredBody as Any,
                "structuredContentLength": structuredContentLength as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "Content-MD5",
            "x-ms-content-crc64",
            "Range",
            "x-ms-lease-id",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "x-ms-encryption-scope",
            "x-ms-if-sequence-number-le",
            "x-ms-if-sequence-number-lt",
            "x-ms-if-sequence-number-eq",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
            "x-ms-structured-body",
            "x-ms-structured-content-length",
            "x-ms-page-write",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            range: values.range,
            clientRequestId: values.clientRequestId,
            contentMd5: values.contentMd5,
            contentCrc64: values.contentCrc64,
            leaseId: values.leaseId,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            encryptionScope: values.encryptionScope,
            ifSequenceNumberLe: values.ifSequenceNumberLe,
            ifSequenceNumberLt: values.ifSequenceNumberLt,
            ifSequenceNumberEq: values.ifSequenceNumberEq,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags,
            structuredBody: values.structuredBody,
            structuredContentLength: values.structuredContentLength
        )
    }

    public var values: Values {
        .init(
            range: range,
            clientRequestId: clientRequestId,
            contentMd5: contentMd5,
            contentCrc64: contentCrc64,
            leaseId: leaseId,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            encryptionScope: encryptionScope,
            ifSequenceNumberLe: ifSequenceNumberLe,
            ifSequenceNumberLt: ifSequenceNumberLt,
            ifSequenceNumberEq: ifSequenceNumberEq,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags,
            structuredBody: structuredBody,
            structuredContentLength: structuredContentLength
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Range")
        public var range: String
        @Named("x-ms-page-write")
        public let pageWrite: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders.Values.XMsPageWrite
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-if-sequence-number-le")
        public var ifSequenceNumberLe: Int64?
        @Named("x-ms-if-sequence-number-lt")
        public var ifSequenceNumberLt: Int64?
        @Named("x-ms-if-sequence-number-eq")
        public var ifSequenceNumberEq: Int64?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("x-ms-structured-body")
        public var structuredBody: String?
        @Named("x-ms-structured-content-length")
        public var structuredContentLength: Int64?

        public init(
            range: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            leaseId: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            ifSequenceNumberLe: Int64? = nil,
            ifSequenceNumberLt: Int64? = nil,
            ifSequenceNumberEq: Int64? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            structuredBody: String? = nil,
            structuredContentLength: Int64? = nil
        ) {
            self.range = range
            self.clientRequestId = clientRequestId
            self.contentMd5 = contentMd5
            self.contentCrc64 = contentCrc64
            self.leaseId = leaseId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifSequenceNumberLe = ifSequenceNumberLe
            self.ifSequenceNumberLt = ifSequenceNumberLt
            self.ifSequenceNumberEq = ifSequenceNumberEq
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.structuredBody = structuredBody
            self.structuredContentLength = structuredContentLength
            self.pageWrite = .update
        }

        private init(
            range: String,
            pageWrite: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders.Values.XMsPageWrite,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes?,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes?,
            leaseId: String?,
            encryptionKey: String?,
            encryptionKeySha256: String?,
            encryptionAlgorithm: String?,
            encryptionScope: String?,
            ifSequenceNumberLe: Int64?,
            ifSequenceNumberLt: Int64?,
            ifSequenceNumberEq: Int64?,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?,
            ifNoneMatch: String?,
            ifMatch: String?,
            ifTags: String?,
            structuredBody: String?,
            structuredContentLength: Int64?
        ) {
            self.range = range
            self.pageWrite = pageWrite
            self.clientRequestId = clientRequestId
            self.contentMd5 = contentMd5
            self.contentCrc64 = contentCrc64
            self.leaseId = leaseId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifSequenceNumberLe = ifSequenceNumberLe
            self.ifSequenceNumberLt = ifSequenceNumberLt
            self.ifSequenceNumberEq = ifSequenceNumberEq
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.structuredBody = structuredBody
            self.structuredContentLength = structuredContentLength
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "range": range as Any,
                "clientRequestId": clientRequestId as Any,
                "contentMd5": contentMd5 as Any,
                "contentCrc64": contentCrc64 as Any,
                "leaseId": leaseId as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "ifSequenceNumberLe": ifSequenceNumberLe as Any,
                "ifSequenceNumberLt": ifSequenceNumberLt as Any,
                "ifSequenceNumberEq": ifSequenceNumberEq as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "structuredBody": structuredBody as Any,
                "structuredContentLength": structuredContentLength as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.DeleteImmutabilityPolicyHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.DeleteImmutabilityPolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ClearPagesHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "range": range as Any,
                "clientRequestId": clientRequestId as Any,
                "leaseId": leaseId as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "ifSequenceNumberLe": ifSequenceNumberLe as Any,
                "ifSequenceNumberLt": ifSequenceNumberLt as Any,
                "ifSequenceNumberEq": ifSequenceNumberEq as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ClearPagesHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "Range",
            "x-ms-lease-id",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "x-ms-encryption-scope",
            "x-ms-if-sequence-number-le",
            "x-ms-if-sequence-number-lt",
            "x-ms-if-sequence-number-eq",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            range: values.range,
            clientRequestId: values.clientRequestId,
            leaseId: values.leaseId,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            encryptionScope: values.encryptionScope,
            ifSequenceNumberLe: values.ifSequenceNumberLe,
            ifSequenceNumberLt: values.ifSequenceNumberLt,
            ifSequenceNumberEq: values.ifSequenceNumberEq,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags
        )
    }

    public var values: Values {
        .init(
            range: range,
            clientRequestId: clientRequestId,
            leaseId: leaseId,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            encryptionScope: encryptionScope,
            ifSequenceNumberLe: ifSequenceNumberLe,
            ifSequenceNumberLt: ifSequenceNumberLt,
            ifSequenceNumberEq: ifSequenceNumberEq,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ClearPagesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Range")
        public var range: String
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-if-sequence-number-le")
        public var ifSequenceNumberLe: Int64?
        @Named("x-ms-if-sequence-number-lt")
        public var ifSequenceNumberLt: Int64?
        @Named("x-ms-if-sequence-number-eq")
        public var ifSequenceNumberEq: Int64?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?

        public init(
            range: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            ifSequenceNumberLe: Int64? = nil,
            ifSequenceNumberLt: Int64? = nil,
            ifSequenceNumberEq: Int64? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.range = range
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifSequenceNumberLe = ifSequenceNumberLe
            self.ifSequenceNumberLt = ifSequenceNumberLt
            self.ifSequenceNumberEq = ifSequenceNumberEq
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ClearPagesHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "range": range as Any,
                "clientRequestId": clientRequestId as Any,
                "leaseId": leaseId as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "ifSequenceNumberLe": ifSequenceNumberLe as Any,
                "ifSequenceNumberLt": ifSequenceNumberLt as Any,
                "ifSequenceNumberEq": ifSequenceNumberEq as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetBlockListQuery.BlockListType {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetBlockListQuery {
    public enum BlockListType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case committed
        case uncommitted
        case all
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetBlockListHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-lease-id", "x-ms-if-tags"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId, leaseId: values.leaseId, ifTags: values.ifTags)
    }

    public var values: Values { .init(clientRequestId: clientRequestId, leaseId: leaseId, ifTags: ifTags) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetBlockListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, leaseId: String? = nil, ifTags: String? = nil) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "copySource": copySource as Any,
                "clientRequestId": clientRequestId as Any,
                "sourceRange": sourceRange as Any,
                "sourceContentMd5": sourceContentMd5 as Any,
                "sourceContentCrc64": sourceContentCrc64 as Any,
                "contentMd5": contentMd5 as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "leaseId": leaseId as Any,
                "blobConditionMaxsize": blobConditionMaxsize as Any,
                "blobConditionAppendpos": blobConditionAppendpos as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "sourceIfModifiedSince": sourceIfModifiedSince as Any,
                "sourceIfUnmodifiedSince": sourceIfUnmodifiedSince as Any,
                "sourceIfMatch": sourceIfMatch as Any,
                "sourceIfNoneMatch": sourceIfNoneMatch as Any,
                "copySourceAuthorization": copySourceAuthorization.map { _ in "hidden" } as Any,
                "fileRequestIntent": fileRequestIntent as Any,
                "sourceEncryptionKey": sourceEncryptionKey.map { _ in "hidden" } as Any,
                "sourceEncryptionKeySha256": sourceEncryptionKeySha256 as Any,
                "sourceEncryptionAlgorithm": sourceEncryptionAlgorithm as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "x-ms-copy-source",
            "x-ms-source-range",
            "x-ms-source-content-md5",
            "x-ms-source-content-crc64",
            "Content-MD5",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "x-ms-encryption-scope",
            "x-ms-lease-id",
            "x-ms-blob-condition-maxsize",
            "x-ms-blob-condition-appendpos",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
            "x-ms-source-if-modified-since",
            "x-ms-source-if-unmodified-since",
            "x-ms-source-if-match",
            "x-ms-source-if-none-match",
            "x-ms-copy-source-authorization",
            "x-ms-file-request-intent",
            "x-ms-source-encryption-key",
            "x-ms-source-encryption-key-sha256",
            "x-ms-source-encryption-algorithm",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            copySource: values.copySource,
            clientRequestId: values.clientRequestId,
            sourceRange: values.sourceRange,
            sourceContentMd5: values.sourceContentMd5,
            sourceContentCrc64: values.sourceContentCrc64,
            contentMd5: values.contentMd5,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            encryptionScope: values.encryptionScope,
            leaseId: values.leaseId,
            blobConditionMaxsize: values.blobConditionMaxsize,
            blobConditionAppendpos: values.blobConditionAppendpos,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags,
            sourceIfModifiedSince: values.sourceIfModifiedSince,
            sourceIfUnmodifiedSince: values.sourceIfUnmodifiedSince,
            sourceIfMatch: values.sourceIfMatch,
            sourceIfNoneMatch: values.sourceIfNoneMatch,
            copySourceAuthorization: values.copySourceAuthorization,
            fileRequestIntent: values.fileRequestIntent,
            sourceEncryptionKey: values.sourceEncryptionKey,
            sourceEncryptionKeySha256: values.sourceEncryptionKeySha256,
            sourceEncryptionAlgorithm: values.sourceEncryptionAlgorithm
        )
    }

    public var values: Values {
        .init(
            copySource: copySource,
            clientRequestId: clientRequestId,
            sourceRange: sourceRange,
            sourceContentMd5: sourceContentMd5,
            sourceContentCrc64: sourceContentCrc64,
            contentMd5: contentMd5,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            encryptionScope: encryptionScope,
            leaseId: leaseId,
            blobConditionMaxsize: blobConditionMaxsize,
            blobConditionAppendpos: blobConditionAppendpos,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags,
            sourceIfModifiedSince: sourceIfModifiedSince,
            sourceIfUnmodifiedSince: sourceIfUnmodifiedSince,
            sourceIfMatch: sourceIfMatch,
            sourceIfNoneMatch: sourceIfNoneMatch,
            copySourceAuthorization: copySourceAuthorization,
            fileRequestIntent: fileRequestIntent,
            sourceEncryptionKey: sourceEncryptionKey,
            sourceEncryptionKeySha256: sourceEncryptionKeySha256,
            sourceEncryptionAlgorithm: sourceEncryptionAlgorithm
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-copy-source")
        public var copySource: String
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-source-range")
        public var sourceRange: String?
        @Named("x-ms-source-content-md5")
        public var sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-source-content-crc64")
        public var sourceContentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-blob-condition-maxsize")
        public var blobConditionMaxsize: Int64?
        @Named("x-ms-blob-condition-appendpos")
        public var blobConditionAppendpos: Int64?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("x-ms-source-if-modified-since")
        public var sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-source-if-unmodified-since")
        public var sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-source-if-match")
        public var sourceIfMatch: String?
        @Named("x-ms-source-if-none-match")
        public var sourceIfNoneMatch: String?
        @Named("x-ms-copy-source-authorization")
        public var copySourceAuthorization: String?
        @Named("x-ms-file-request-intent")
        public var fileRequestIntent: String?
        @Named("x-ms-source-encryption-key")
        public var sourceEncryptionKey: String?
        @Named("x-ms-source-encryption-key-sha256")
        public var sourceEncryptionKeySha256: String?
        @Named("x-ms-source-encryption-algorithm")
        public var sourceEncryptionAlgorithm: String?

        public init(
            copySource: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceRange: String? = nil,
            sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            sourceContentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            leaseId: String? = nil,
            blobConditionMaxsize: Int64? = nil,
            blobConditionAppendpos: Int64? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfMatch: String? = nil,
            sourceIfNoneMatch: String? = nil,
            copySourceAuthorization: String? = nil,
            fileRequestIntent: String? = nil,
            sourceEncryptionKey: String? = nil,
            sourceEncryptionKeySha256: String? = nil,
            sourceEncryptionAlgorithm: String? = nil
        ) {
            self.copySource = copySource
            self.clientRequestId = clientRequestId
            self.sourceRange = sourceRange
            self.sourceContentMd5 = sourceContentMd5
            self.sourceContentCrc64 = sourceContentCrc64
            self.contentMd5 = contentMd5
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.leaseId = leaseId
            self.blobConditionMaxsize = blobConditionMaxsize
            self.blobConditionAppendpos = blobConditionAppendpos
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.sourceIfModifiedSince = sourceIfModifiedSince
            self.sourceIfUnmodifiedSince = sourceIfUnmodifiedSince
            self.sourceIfMatch = sourceIfMatch
            self.sourceIfNoneMatch = sourceIfNoneMatch
            self.copySourceAuthorization = copySourceAuthorization
            self.fileRequestIntent = fileRequestIntent
            self.sourceEncryptionKey = sourceEncryptionKey
            self.sourceEncryptionKeySha256 = sourceEncryptionKeySha256
            self.sourceEncryptionAlgorithm = sourceEncryptionAlgorithm
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "copySource": copySource as Any,
                "clientRequestId": clientRequestId as Any,
                "sourceRange": sourceRange as Any,
                "sourceContentMd5": sourceContentMd5 as Any,
                "sourceContentCrc64": sourceContentCrc64 as Any,
                "contentMd5": contentMd5 as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "leaseId": leaseId as Any,
                "blobConditionMaxsize": blobConditionMaxsize as Any,
                "blobConditionAppendpos": blobConditionAppendpos as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "sourceIfModifiedSince": sourceIfModifiedSince as Any,
                "sourceIfUnmodifiedSince": sourceIfUnmodifiedSince as Any,
                "sourceIfMatch": sourceIfMatch as Any,
                "sourceIfNoneMatch": sourceIfNoneMatch as Any,
                "copySourceAuthorization": copySourceAuthorization.map { _ in "hidden" } as Any,
                "fileRequestIntent": fileRequestIntent as Any,
                "sourceEncryptionKey": sourceEncryptionKey.map { _ in "hidden" } as Any,
                "sourceEncryptionKeySha256": sourceEncryptionKeySha256 as Any,
                "sourceEncryptionAlgorithm": sourceEncryptionAlgorithm as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.StageBlockHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "contentMd5": contentMd5 as Any,
                "contentCrc64": contentCrc64 as Any,
                "leaseId": leaseId as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "structuredBody": structuredBody as Any,
                "structuredContentLength": structuredContentLength as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.StageBlockHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "Content-MD5",
            "x-ms-content-crc64",
            "x-ms-lease-id",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "x-ms-encryption-scope",
            "x-ms-structured-body",
            "x-ms-structured-content-length",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            contentMd5: values.contentMd5,
            contentCrc64: values.contentCrc64,
            leaseId: values.leaseId,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            encryptionScope: values.encryptionScope,
            structuredBody: values.structuredBody,
            structuredContentLength: values.structuredContentLength
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            contentMd5: contentMd5,
            contentCrc64: contentCrc64,
            leaseId: leaseId,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            encryptionScope: encryptionScope,
            structuredBody: structuredBody,
            structuredContentLength: structuredContentLength
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.StageBlockHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-structured-body")
        public var structuredBody: String?
        @Named("x-ms-structured-content-length")
        public var structuredContentLength: Int64?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            leaseId: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            structuredBody: String? = nil,
            structuredContentLength: Int64? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.contentMd5 = contentMd5
            self.contentCrc64 = contentCrc64
            self.leaseId = leaseId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.structuredBody = structuredBody
            self.structuredContentLength = structuredContentLength
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.StageBlockHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "contentMd5": contentMd5 as Any,
                "contentCrc64": contentCrc64 as Any,
                "leaseId": leaseId as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "structuredBody": structuredBody as Any,
                "structuredContentLength": structuredContentLength as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetExpiryHeaders.Values.ExpiryOption {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetExpiryHeaders.Values {
    public enum ExpiryOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case neverExpire = "NeverExpire"
        case relativeToCreation = "RelativeToCreation"
        case relativeToNow = "RelativeToNow"
        case absolute = "Absolute"
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetExpiryHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-expiry-option", "x-ms-expiry-time"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expiryOption: values.expiryOption, clientRequestId: values.clientRequestId, expiryTime: values.expiryTime)
    }

    public var values: Values { .init(expiryOption: expiryOption, clientRequestId: clientRequestId, expiryTime: expiryTime) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetExpiryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-expiry-option")
        public var expiryOption: MicrosoftAzureStorageBlobContracts1.Request.SetExpiryHeaders.Values.ExpiryOption
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-expiry-time")
        public var expiryTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(
            expiryOption: MicrosoftAzureStorageBlobContracts1.Request.SetExpiryHeaders.Values.ExpiryOption,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            expiryTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
        ) {
            self.expiryOption = expiryOption
            self.clientRequestId = clientRequestId
            self.expiryTime = expiryTime
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyHeaders.Values.ImmutabilityPolicyMode {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyHeaders.Values {
    public enum ImmutabilityPolicyMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mutable
        case locked
        case unlocked
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "If-Unmodified-Since", "x-ms-immutability-policy-until-date", "x-ms-immutability-policy-mode"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            immutabilityPolicyUntilDate: values.immutabilityPolicyUntilDate,
            clientRequestId: values.clientRequestId,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            immutabilityPolicyMode: values.immutabilityPolicyMode
        )
    }

    public var values: Values {
        .init(immutabilityPolicyUntilDate: immutabilityPolicyUntilDate, clientRequestId: clientRequestId, ifUnmodifiedSince: ifUnmodifiedSince, immutabilityPolicyMode: immutabilityPolicyMode)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-immutability-policy-until-date")
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-immutability-policy-mode")
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyHeaders.Values.ImmutabilityPolicyMode?

        public init(
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyHeaders.Values.ImmutabilityPolicyMode? = nil
        ) {
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.clientRequestId = clientRequestId
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.immutabilityPolicyMode = immutabilityPolicyMode
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CopyIncrementalHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "If-Modified-Since", "If-Unmodified-Since", "If-None-Match", "If-Match", "x-ms-if-tags", "x-ms-copy-source"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            copySource: values.copySource,
            clientRequestId: values.clientRequestId,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags
        )
    }

    public var values: Values {
        .init(
            copySource: copySource,
            clientRequestId: clientRequestId,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CopyIncrementalHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-copy-source")
        public var copySource: String
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?

        public init(
            copySource: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.copySource = copySource
            self.clientRequestId = clientRequestId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerQueryHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-lease-id", "x-ms-proposed-lease-id", "If-Modified-Since", "If-Unmodified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            leaseId: values.leaseId,
            proposedLeaseId: values.proposedLeaseId,
            clientRequestId: values.clientRequestId,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince
        )
    }

    public var values: Values { .init(leaseId: leaseId, proposedLeaseId: proposedLeaseId, clientRequestId: clientRequestId, ifModifiedSince: ifModifiedSince, ifUnmodifiedSince: ifUnmodifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-lease-id")
        public var leaseId: String
        @Named("x-ms-proposed-lease-id")
        public var proposedLeaseId: String
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(
            leaseId: String,
            proposedLeaseId: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
        ) {
            self.leaseId = leaseId
            self.proposedLeaseId = proposedLeaseId
            self.clientRequestId = clientRequestId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerQueryHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-lease-duration", "x-ms-proposed-lease-id", "If-Modified-Since", "If-Unmodified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            leaseDuration: values.leaseDuration,
            clientRequestId: values.clientRequestId,
            proposedLeaseId: values.proposedLeaseId,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince
        )
    }

    public var values: Values {
        .init(leaseDuration: leaseDuration, clientRequestId: clientRequestId, proposedLeaseId: proposedLeaseId, ifModifiedSince: ifModifiedSince, ifUnmodifiedSince: ifUnmodifiedSince)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-lease-duration")
        public var leaseDuration: Int32
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-proposed-lease-id")
        public var proposedLeaseId: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(
            leaseDuration: Int32,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            proposedLeaseId: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
        ) {
            self.leaseDuration = leaseDuration
            self.clientRequestId = clientRequestId
            self.proposedLeaseId = proposedLeaseId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerQueryHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-lease-id", "If-Modified-Since", "If-Unmodified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(leaseId: values.leaseId, clientRequestId: values.clientRequestId, ifModifiedSince: values.ifModifiedSince, ifUnmodifiedSince: values.ifUnmodifiedSince)
    }

    public var values: Values { .init(leaseId: leaseId, clientRequestId: clientRequestId, ifModifiedSince: ifModifiedSince, ifUnmodifiedSince: ifUnmodifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-lease-id")
        public var leaseId: String
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(
            leaseId: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
        ) {
            self.leaseId = leaseId
            self.clientRequestId = clientRequestId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerQueryHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-lease-id", "If-Modified-Since", "If-Unmodified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(leaseId: values.leaseId, clientRequestId: values.clientRequestId, ifModifiedSince: values.ifModifiedSince, ifUnmodifiedSince: values.ifUnmodifiedSince)
    }

    public var values: Values { .init(leaseId: leaseId, clientRequestId: clientRequestId, ifModifiedSince: ifModifiedSince, ifUnmodifiedSince: ifUnmodifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-lease-id")
        public var leaseId: String
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(
            leaseId: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
        ) {
            self.leaseId = leaseId
            self.clientRequestId = clientRequestId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerQueryHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "If-Modified-Since", "If-Unmodified-Since", "x-ms-lease-break-period"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId, ifModifiedSince: values.ifModifiedSince, ifUnmodifiedSince: values.ifUnmodifiedSince, leaseBreakPeriod: values.leaseBreakPeriod)
    }

    public var values: Values { .init(clientRequestId: clientRequestId, ifModifiedSince: ifModifiedSince, ifUnmodifiedSince: ifUnmodifiedSince, leaseBreakPeriod: leaseBreakPeriod) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-lease-break-period")
        public var leaseBreakPeriod: Int32?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            leaseBreakPeriod: Int32? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.leaseBreakPeriod = leaseBreakPeriod
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerBlobHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-lease-break-period", "If-Modified-Since", "If-Unmodified-Since", "If-None-Match", "If-Match", "x-ms-if-tags"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            leaseBreakPeriod: values.leaseBreakPeriod,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            leaseBreakPeriod: leaseBreakPeriod,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-break-period")
        public var leaseBreakPeriod: Int32?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseBreakPeriod: Int32? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseBreakPeriod = leaseBreakPeriod
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListContainersQuery.Include {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListContainersQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case metadata
        case deleted
        case system
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListContainersHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListContainersHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetLegalHoldHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-legal-hold"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(legalHold: values.legalHold, clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(legalHold: legalHold, clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetLegalHoldHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-legal-hold")
        public var legalHold: Bool
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(legalHold: Bool, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.legalHold = legalHold
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ResizeHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "blobContentLength": blobContentLength as Any,
                "clientRequestId": clientRequestId as Any,
                "leaseId": leaseId as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ResizeHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "x-ms-lease-id",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "x-ms-encryption-scope",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
            "x-ms-blob-content-length",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            blobContentLength: values.blobContentLength,
            clientRequestId: values.clientRequestId,
            leaseId: values.leaseId,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            encryptionScope: values.encryptionScope,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags
        )
    }

    public var values: Values {
        .init(
            blobContentLength: blobContentLength,
            clientRequestId: clientRequestId,
            leaseId: leaseId,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            encryptionScope: encryptionScope,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ResizeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-blob-content-length")
        public var blobContentLength: Int64
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?

        public init(
            blobContentLength: Int64,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.blobContentLength = blobContentLength
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ResizeHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "blobContentLength": blobContentLength as Any,
                "clientRequestId": clientRequestId as Any,
                "leaseId": leaseId as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberHeaders.Values.SequenceNumberAction {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberHeaders.Values {
    public enum SequenceNumberAction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case increment
        case max
        case update
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "x-ms-lease-id",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
            "x-ms-sequence-number-action",
            "x-ms-blob-sequence-number",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            sequenceNumberAction: values.sequenceNumberAction,
            clientRequestId: values.clientRequestId,
            leaseId: values.leaseId,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags,
            blobSequenceNumber: values.blobSequenceNumber
        )
    }

    public var values: Values {
        .init(
            sequenceNumberAction: sequenceNumberAction,
            clientRequestId: clientRequestId,
            leaseId: leaseId,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags,
            blobSequenceNumber: blobSequenceNumber
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-sequence-number-action")
        public var sequenceNumberAction: MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberHeaders.Values.SequenceNumberAction
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("x-ms-blob-sequence-number")
        public var blobSequenceNumber: Int64?

        public init(
            sequenceNumberAction: MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberHeaders.Values.SequenceNumberAction,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            blobSequenceNumber: Int64? = nil
        ) {
            self.sequenceNumberAction = sequenceNumberAction
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.blobSequenceNumber = blobSequenceNumber
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.Values.AccessTier {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.Values.RehydratePriority {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.Values {
    public enum AccessTier: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case p4 = "P4"
        case p6 = "P6"
        case p10 = "P10"
        case p15 = "P15"
        case p20 = "P20"
        case p30 = "P30"
        case p40 = "P40"
        case p50 = "P50"
        case p60 = "P60"
        case p70 = "P70"
        case p80 = "P80"
        case hot = "Hot"
        case cool = "Cool"
        case archive = "Archive"
        case premium = "Premium"
        case cold = "Cold"
        case smart = "Smart"
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.Values {
    public enum RehydratePriority: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case high = "High"
        case standard = "Standard"
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-access-tier", "x-ms-rehydrate-priority", "x-ms-lease-id", "x-ms-if-tags"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(accessTier: values.accessTier, clientRequestId: values.clientRequestId, rehydratePriority: values.rehydratePriority, leaseId: values.leaseId, ifTags: values.ifTags)
    }

    public var values: Values { .init(accessTier: accessTier, clientRequestId: clientRequestId, rehydratePriority: rehydratePriority, leaseId: leaseId, ifTags: ifTags) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-access-tier")
        public var accessTier: MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.Values.AccessTier
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-rehydrate-priority")
        public var rehydratePriority: MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.Values.RehydratePriority?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?

        public init(
            accessTier: MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.Values.AccessTier,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            rehydratePriority: MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.Values.RehydratePriority? = nil,
            leaseId: String? = nil,
            ifTags: String? = nil
        ) {
            self.accessTier = accessTier
            self.clientRequestId = clientRequestId
            self.rehydratePriority = rehydratePriority
            self.leaseId = leaseId
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetLayoutHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "range": range as Any,
                "leaseId": leaseId as Any,
                "ifTags": ifTags as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifMatch": ifMatch as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetLayoutHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "Range",
            "x-ms-lease-id",
            "x-ms-if-tags",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-Match",
            "If-None-Match",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            range: values.range,
            leaseId: values.leaseId,
            ifTags: values.ifTags,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifMatch: values.ifMatch,
            ifNoneMatch: values.ifNoneMatch,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            range: range,
            leaseId: leaseId,
            ifTags: ifTags,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifMatch: ifMatch,
            ifNoneMatch: ifNoneMatch,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetLayoutHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Range")
        public var range: String?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            range: String? = nil,
            leaseId: String? = nil,
            ifTags: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifMatch: String? = nil,
            ifNoneMatch: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.range = range
            self.leaseId = leaseId
            self.ifTags = ifTags
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifMatch = ifMatch
            self.ifNoneMatch = ifNoneMatch
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetLayoutHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "range": range as Any,
                "leaseId": leaseId as Any,
                "ifTags": ifTags as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifMatch": ifMatch as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "Range", "x-ms-lease-id", "If-Modified-Since", "If-Unmodified-Since", "If-None-Match", "If-Match", "x-ms-if-tags"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            range: values.range,
            leaseId: values.leaseId,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            range: range,
            leaseId: leaseId,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Range")
        public var range: String?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            range: String? = nil,
            leaseId: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.range = range
            self.leaseId = leaseId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.AppendBlockHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "contentMd5": contentMd5 as Any,
                "contentCrc64": contentCrc64 as Any,
                "leaseId": leaseId as Any,
                "blobConditionMaxsize": blobConditionMaxsize as Any,
                "blobConditionAppendpos": blobConditionAppendpos as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "structuredBody": structuredBody as Any,
                "structuredContentLength": structuredContentLength as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.AppendBlockHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "Content-MD5",
            "x-ms-content-crc64",
            "x-ms-lease-id",
            "x-ms-blob-condition-maxsize",
            "x-ms-blob-condition-appendpos",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "x-ms-encryption-scope",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
            "x-ms-structured-body",
            "x-ms-structured-content-length",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            contentMd5: values.contentMd5,
            contentCrc64: values.contentCrc64,
            leaseId: values.leaseId,
            blobConditionMaxsize: values.blobConditionMaxsize,
            blobConditionAppendpos: values.blobConditionAppendpos,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            encryptionScope: values.encryptionScope,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags,
            structuredBody: values.structuredBody,
            structuredContentLength: values.structuredContentLength
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            contentMd5: contentMd5,
            contentCrc64: contentCrc64,
            leaseId: leaseId,
            blobConditionMaxsize: blobConditionMaxsize,
            blobConditionAppendpos: blobConditionAppendpos,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            encryptionScope: encryptionScope,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags,
            structuredBody: structuredBody,
            structuredContentLength: structuredContentLength
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.AppendBlockHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-blob-condition-maxsize")
        public var blobConditionMaxsize: Int64?
        @Named("x-ms-blob-condition-appendpos")
        public var blobConditionAppendpos: Int64?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("x-ms-structured-body")
        public var structuredBody: String?
        @Named("x-ms-structured-content-length")
        public var structuredContentLength: Int64?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            leaseId: String? = nil,
            blobConditionMaxsize: Int64? = nil,
            blobConditionAppendpos: Int64? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            structuredBody: String? = nil,
            structuredContentLength: Int64? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.contentMd5 = contentMd5
            self.contentCrc64 = contentCrc64
            self.leaseId = leaseId
            self.blobConditionMaxsize = blobConditionMaxsize
            self.blobConditionAppendpos = blobConditionAppendpos
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.structuredBody = structuredBody
            self.structuredContentLength = structuredContentLength
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.AppendBlockHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "contentMd5": contentMd5 as Any,
                "contentCrc64": contentCrc64 as Any,
                "leaseId": leaseId as Any,
                "blobConditionMaxsize": blobConditionMaxsize as Any,
                "blobConditionAppendpos": blobConditionAppendpos as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "structuredBody": structuredBody as Any,
                "structuredContentLength": structuredContentLength as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values.AccessTier {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values.ImmutabilityPolicyMode {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values {
    public enum AccessTier: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case p4 = "P4"
        case p6 = "P6"
        case p10 = "P10"
        case p15 = "P15"
        case p20 = "P20"
        case p30 = "P30"
        case p40 = "P40"
        case p50 = "P50"
        case p60 = "P60"
        case p70 = "P70"
        case p80 = "P80"
        case hot = "Hot"
        case cool = "Cool"
        case archive = "Archive"
        case premium = "Premium"
        case cold = "Cold"
        case smart = "Smart"
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values {
    public enum ImmutabilityPolicyMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mutable
        case locked
        case unlocked
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "blobCacheControl": blobCacheControl as Any,
                "blobContentType": blobContentType as Any,
                "blobContentEncoding": blobContentEncoding as Any,
                "blobContentLanguage": blobContentLanguage as Any,
                "blobContentMd5": blobContentMd5 as Any,
                "contentMd5": contentMd5 as Any,
                "contentCrc64": contentCrc64 as Any,
                "leaseId": leaseId as Any,
                "blobContentDisposition": blobContentDisposition as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "accessTier": accessTier as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "tags": tags as Any,
                "immutabilityPolicyUntilDate": immutabilityPolicyUntilDate as Any,
                "immutabilityPolicyMode": immutabilityPolicyMode as Any,
                "legalHold": legalHold as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "x-ms-blob-cache-control",
            "x-ms-blob-content-type",
            "x-ms-blob-content-encoding",
            "x-ms-blob-content-language",
            "x-ms-blob-content-md5",
            "Content-MD5",
            "x-ms-content-crc64",
            "x-ms-lease-id",
            "x-ms-blob-content-disposition",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "x-ms-encryption-scope",
            "x-ms-access-tier",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
            "x-ms-tags",
            "x-ms-immutability-policy-until-date",
            "x-ms-immutability-policy-mode",
            "x-ms-legal-hold",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-ms-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            blobCacheControl: values.blobCacheControl,
            blobContentType: values.blobContentType,
            blobContentEncoding: values.blobContentEncoding,
            blobContentLanguage: values.blobContentLanguage,
            blobContentMd5: values.blobContentMd5,
            contentMd5: values.contentMd5,
            contentCrc64: values.contentCrc64,
            leaseId: values.leaseId,
            blobContentDisposition: values.blobContentDisposition,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            encryptionScope: values.encryptionScope,
            accessTier: values.accessTier,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags,
            tags: values.tags,
            immutabilityPolicyUntilDate: values.immutabilityPolicyUntilDate,
            immutabilityPolicyMode: values.immutabilityPolicyMode,
            legalHold: values.legalHold,
            metadata: prefixed["x-ms-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            blobCacheControl: blobCacheControl,
            blobContentType: blobContentType,
            blobContentEncoding: blobContentEncoding,
            blobContentLanguage: blobContentLanguage,
            blobContentMd5: blobContentMd5,
            contentMd5: contentMd5,
            contentCrc64: contentCrc64,
            leaseId: leaseId,
            blobContentDisposition: blobContentDisposition,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            encryptionScope: encryptionScope,
            accessTier: accessTier,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags,
            tags: tags,
            immutabilityPolicyUntilDate: immutabilityPolicyUntilDate,
            immutabilityPolicyMode: immutabilityPolicyMode,
            legalHold: legalHold
        )
    }

    public var prefixed: [String: [String: String]] { ["x-ms-meta-": metadata] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-blob-cache-control")
        public var blobCacheControl: String?
        @Named("x-ms-blob-content-type")
        public var blobContentType: String?
        @Named("x-ms-blob-content-encoding")
        public var blobContentEncoding: String?
        @Named("x-ms-blob-content-language")
        public var blobContentLanguage: String?
        @Named("x-ms-blob-content-md5")
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-blob-content-disposition")
        public var blobContentDisposition: String?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-access-tier")
        public var accessTier: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values.AccessTier?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("x-ms-tags")
        public var tags: String?
        @Named("x-ms-immutability-policy-until-date")
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-immutability-policy-mode")
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values.ImmutabilityPolicyMode?
        @Named("x-ms-legal-hold")
        public var legalHold: Bool?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            blobCacheControl: String? = nil,
            blobContentType: String? = nil,
            blobContentEncoding: String? = nil,
            blobContentLanguage: String? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            leaseId: String? = nil,
            blobContentDisposition: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            accessTier: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values.AccessTier? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            tags: String? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values.ImmutabilityPolicyMode? = nil,
            legalHold: Bool? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.blobCacheControl = blobCacheControl
            self.blobContentType = blobContentType
            self.blobContentEncoding = blobContentEncoding
            self.blobContentLanguage = blobContentLanguage
            self.blobContentMd5 = blobContentMd5
            self.contentMd5 = contentMd5
            self.contentCrc64 = contentCrc64
            self.leaseId = leaseId
            self.blobContentDisposition = blobContentDisposition
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.accessTier = accessTier
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.tags = tags
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.legalHold = legalHold
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "blobCacheControl": blobCacheControl as Any,
                "blobContentType": blobContentType as Any,
                "blobContentEncoding": blobContentEncoding as Any,
                "blobContentLanguage": blobContentLanguage as Any,
                "blobContentMd5": blobContentMd5 as Any,
                "contentMd5": contentMd5 as Any,
                "contentCrc64": contentCrc64 as Any,
                "leaseId": leaseId as Any,
                "blobContentDisposition": blobContentDisposition as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "accessTier": accessTier as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "tags": tags as Any,
                "immutabilityPolicyUntilDate": immutabilityPolicyUntilDate as Any,
                "immutabilityPolicyMode": immutabilityPolicyMode as Any,
                "legalHold": legalHold as Any,
                "metadata": metadata as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "leaseId": leaseId as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "x-ms-lease-id",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "x-ms-encryption-scope",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-ms-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            leaseId: values.leaseId,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            encryptionScope: values.encryptionScope,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags,
            metadata: prefixed["x-ms-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            leaseId: leaseId,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            encryptionScope: encryptionScope,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags
        )
    }

    public var prefixed: [String: [String: String]] { ["x-ms-meta-": metadata] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "leaseId": leaseId as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "metadata": metadata as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.QueryHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "leaseId": leaseId as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.QueryHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "x-ms-lease-id",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            leaseId: values.leaseId,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            leaseId: leaseId,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.QueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.QueryHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "leaseId": leaseId as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.Query.QueryType {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.Query {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    queryType: try XML.Member("QueryType", MicrosoftAzureStorageBlobContracts1.Request.Query.QueryType.markup).required(in: xml),
                    expression: try XML.Member("Expression", String.markup).required(in: xml),
                    inputSerialization: try XML.Member("InputSerialization", Microsoft.Azure.Storage.Blob.QuerySerialization.markup).optional(in: xml),
                    outputSerialization: try XML.Member("OutputSerialization", Microsoft.Azure.Storage.Blob.QuerySerialization.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("QueryType", MicrosoftAzureStorageBlobContracts1.Request.Query.QueryType.markup).write(value.queryType, into: &xml)
                try XML.Member("Expression", String.markup).write(value.expression, into: &xml)
                try XML.Member("InputSerialization", Microsoft.Azure.Storage.Blob.QuerySerialization.markup).write(value.inputSerialization, into: &xml)
                try XML.Member("OutputSerialization", Microsoft.Azure.Storage.Blob.QuerySerialization.markup).write(value.outputSerialization, into: &xml)
            }
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.Query {
    public enum QueryType: String, Hashable, Sendable, XML.Coded, CustomStringConvertible {
        case sql = "SQL"
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesContainerHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "x-ms-blob-cache-control",
            "x-ms-blob-content-type",
            "x-ms-blob-content-md5",
            "x-ms-blob-content-encoding",
            "x-ms-blob-content-language",
            "x-ms-lease-id",
            "x-ms-blob-content-disposition",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            blobCacheControl: values.blobCacheControl,
            blobContentType: values.blobContentType,
            blobContentMd5: values.blobContentMd5,
            blobContentEncoding: values.blobContentEncoding,
            blobContentLanguage: values.blobContentLanguage,
            leaseId: values.leaseId,
            blobContentDisposition: values.blobContentDisposition,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            blobCacheControl: blobCacheControl,
            blobContentType: blobContentType,
            blobContentMd5: blobContentMd5,
            blobContentEncoding: blobContentEncoding,
            blobContentLanguage: blobContentLanguage,
            leaseId: leaseId,
            blobContentDisposition: blobContentDisposition,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesContainerHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-blob-cache-control")
        public var blobCacheControl: String?
        @Named("x-ms-blob-content-type")
        public var blobContentType: String?
        @Named("x-ms-blob-content-md5")
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-blob-content-encoding")
        public var blobContentEncoding: String?
        @Named("x-ms-blob-content-language")
        public var blobContentLanguage: String?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-blob-content-disposition")
        public var blobContentDisposition: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            blobCacheControl: String? = nil,
            blobContentType: String? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobContentEncoding: String? = nil,
            blobContentLanguage: String? = nil,
            leaseId: String? = nil,
            blobContentDisposition: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.blobCacheControl = blobCacheControl
            self.blobContentType = blobContentType
            self.blobContentMd5 = blobContentMd5
            self.blobContentEncoding = blobContentEncoding
            self.blobContentLanguage = blobContentLanguage
            self.leaseId = leaseId
            self.blobContentDisposition = blobContentDisposition
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SealHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-lease-id", "If-Modified-Since", "If-Unmodified-Since", "If-None-Match", "If-Match", "x-ms-blob-condition-appendpos"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            leaseId: values.leaseId,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            blobConditionAppendpos: values.blobConditionAppendpos
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            leaseId: leaseId,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            blobConditionAppendpos: blobConditionAppendpos
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SealHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-blob-condition-appendpos")
        public var blobConditionAppendpos: Int64?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            blobConditionAppendpos: Int64? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.blobConditionAppendpos = blobConditionAppendpos
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesDiffHeaders {
    public static var names: [String] {
        ["x-ms-client-request-id", "x-ms-previous-snapshot-url", "Range", "x-ms-lease-id", "If-Modified-Since", "If-Unmodified-Since", "If-None-Match", "If-Match", "x-ms-if-tags"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            previousSnapshotUrl: values.previousSnapshotUrl,
            range: values.range,
            leaseId: values.leaseId,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            previousSnapshotUrl: previousSnapshotUrl,
            range: range,
            leaseId: leaseId,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesDiffHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-previous-snapshot-url")
        public var previousSnapshotUrl: String?
        @Named("Range")
        public var range: String?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            previousSnapshotUrl: String? = nil,
            range: String? = nil,
            leaseId: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.previousSnapshotUrl = previousSnapshotUrl
            self.range = range
            self.leaseId = leaseId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "leaseId": leaseId as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "x-ms-encryption-scope",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
            "x-ms-lease-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-ms-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            encryptionScope: values.encryptionScope,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags,
            leaseId: values.leaseId,
            metadata: prefixed["x-ms-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            encryptionScope: encryptionScope,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags,
            leaseId: leaseId
        )
    }

    public var prefixed: [String: [String: String]] { ["x-ms-meta-": metadata] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("x-ms-lease-id")
        public var leaseId: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            leaseId: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.leaseId = leaseId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "leaseId": leaseId as Any,
                "metadata": metadata as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetTagsHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "Content-MD5",
            "x-ms-content-crc64",
            "x-ms-if-tags",
            "x-ms-lease-id",
            "x-ms-blob-if-modified-since",
            "x-ms-blob-if-unmodified-since",
            "x-ms-blob-if-match",
            "x-ms-blob-if-none-match",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            contentMd5: values.contentMd5,
            contentCrc64: values.contentCrc64,
            ifTags: values.ifTags,
            leaseId: values.leaseId,
            blobIfModifiedSince: values.blobIfModifiedSince,
            blobIfUnmodifiedSince: values.blobIfUnmodifiedSince,
            blobIfMatch: values.blobIfMatch,
            blobIfNoneMatch: values.blobIfNoneMatch
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            contentMd5: contentMd5,
            contentCrc64: contentCrc64,
            ifTags: ifTags,
            leaseId: leaseId,
            blobIfModifiedSince: blobIfModifiedSince,
            blobIfUnmodifiedSince: blobIfUnmodifiedSince,
            blobIfMatch: blobIfMatch,
            blobIfNoneMatch: blobIfNoneMatch
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetTagsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-blob-if-modified-since")
        public var blobIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-if-unmodified-since")
        public var blobIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-if-match")
        public var blobIfMatch: String?
        @Named("x-ms-blob-if-none-match")
        public var blobIfNoneMatch: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            ifTags: String? = nil,
            leaseId: String? = nil,
            blobIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobIfMatch: String? = nil,
            blobIfNoneMatch: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.contentMd5 = contentMd5
            self.contentCrc64 = contentCrc64
            self.ifTags = ifTags
            self.leaseId = leaseId
            self.blobIfModifiedSince = blobIfModifiedSince
            self.blobIfUnmodifiedSince = blobIfUnmodifiedSince
            self.blobIfMatch = blobIfMatch
            self.blobIfNoneMatch = blobIfNoneMatch
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetTags {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    tagSet: try XML.Member("TagSet", XML.Coder.list("Tag", Microsoft.Azure.Storage.Blob.BlobTag.markup)).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("TagSet", XML.Coder.list("Tag", Microsoft.Azure.Storage.Blob.BlobTag.markup)).write(value.tagSet, into: &xml)
            }
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UndeleteHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UndeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoQueryHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetTagsHeaders {
    public static var names: [String] {
        ["x-ms-client-request-id", "x-ms-lease-id", "x-ms-if-tags", "x-ms-blob-if-modified-since", "x-ms-blob-if-unmodified-since", "x-ms-blob-if-match", "x-ms-blob-if-none-match"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            leaseId: values.leaseId,
            ifTags: values.ifTags,
            blobIfModifiedSince: values.blobIfModifiedSince,
            blobIfUnmodifiedSince: values.blobIfUnmodifiedSince,
            blobIfMatch: values.blobIfMatch,
            blobIfNoneMatch: values.blobIfNoneMatch
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            leaseId: leaseId,
            ifTags: ifTags,
            blobIfModifiedSince: blobIfModifiedSince,
            blobIfUnmodifiedSince: blobIfUnmodifiedSince,
            blobIfMatch: blobIfMatch,
            blobIfNoneMatch: blobIfNoneMatch
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetTagsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("x-ms-blob-if-modified-since")
        public var blobIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-if-unmodified-since")
        public var blobIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-if-match")
        public var blobIfMatch: String?
        @Named("x-ms-blob-if-none-match")
        public var blobIfNoneMatch: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            ifTags: String? = nil,
            blobIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobIfMatch: String? = nil,
            blobIfNoneMatch: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.ifTags = ifTags
            self.blobIfModifiedSince = blobIfModifiedSince
            self.blobIfUnmodifiedSince = blobIfUnmodifiedSince
            self.blobIfMatch = blobIfMatch
            self.blobIfNoneMatch = blobIfNoneMatch
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowQuery.Include {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case copy
        case deleted
        case metadata
        case snapshots
        case uncommittedblobs
        case versions
        case tags
        case immutabilitypolicy
        case legalhold
        case deletedwithversions
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.RenameHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-source-container-name", "x-ms-source-lease-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(sourceContainerName: values.sourceContainerName, clientRequestId: values.clientRequestId, sourceLeaseId: values.sourceLeaseId)
    }

    public var values: Values { .init(sourceContainerName: sourceContainerName, clientRequestId: clientRequestId, sourceLeaseId: sourceLeaseId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.RenameHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-source-container-name")
        public var sourceContainerName: String
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-source-lease-id")
        public var sourceLeaseId: String?

        public init(sourceContainerName: String, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, sourceLeaseId: String? = nil) {
            self.sourceContainerName = sourceContainerName
            self.clientRequestId = clientRequestId
            self.sourceLeaseId = sourceLeaseId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerQueryHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-lease-id", "If-Modified-Since", "If-Unmodified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId, leaseId: values.leaseId, ifModifiedSince: values.ifModifiedSince, ifUnmodifiedSince: values.ifUnmodifiedSince)
    }

    public var values: Values { .init(clientRequestId: clientRequestId, leaseId: leaseId, ifModifiedSince: ifModifiedSince, ifUnmodifiedSince: ifUnmodifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowQuery.Include {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case copy
        case deleted
        case metadata
        case snapshots
        case uncommittedblobs
        case versions
        case tags
        case immutabilitypolicy
        case legalhold
        case deletedwithversions
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetAccessPolicyHeaders.Values.BlobPublicAccess {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetAccessPolicyHeaders.Values {
    public enum BlobPublicAccess: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case blob
        case container
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetAccessPolicyHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-lease-id", "x-ms-blob-public-access", "If-Modified-Since", "If-Unmodified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            leaseId: values.leaseId,
            blobPublicAccess: values.blobPublicAccess,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince
        )
    }

    public var values: Values { .init(clientRequestId: clientRequestId, leaseId: leaseId, blobPublicAccess: blobPublicAccess, ifModifiedSince: ifModifiedSince, ifUnmodifiedSince: ifUnmodifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetAccessPolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-blob-public-access")
        public var blobPublicAccess: MicrosoftAzureStorageBlobContracts1.Request.SetAccessPolicyHeaders.Values.BlobPublicAccess?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            blobPublicAccess: MicrosoftAzureStorageBlobContracts1.Request.SetAccessPolicyHeaders.Values.BlobPublicAccess? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.blobPublicAccess = blobPublicAccess
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchContainerHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchContainerHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerQuery.Include {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case versions
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyQuery.Include {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case copy
        case deleted
        case metadata
        case snapshots
        case uncommittedblobs
        case versions
        case tags
        case immutabilitypolicy
        case legalhold
        case deletedwithversions
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetAccessPolicyHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-lease-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId, leaseId: values.leaseId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId, leaseId: leaseId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetAccessPolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, leaseId: String? = nil) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListBlobsQuery.Include {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListBlobsQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case copy
        case deleted
        case metadata
        case snapshots
        case uncommittedblobs
        case versions
        case tags
        case immutabilitypolicy
        case legalhold
        case deletedwithversions
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListBlobsHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.ListBlobsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerQueryHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerQueryHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-lease-id", "If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-ms-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId, leaseId: values.leaseId, ifModifiedSince: values.ifModifiedSince, metadata: prefixed["x-ms-meta-"] ?? [:])
    }

    public var values: Values { .init(clientRequestId: clientRequestId, leaseId: leaseId, ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { ["x-ms-meta-": metadata] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, leaseId: String? = nil, ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.RestoreHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-deleted-container-name", "x-ms-deleted-container-version"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId, deletedContainerName: values.deletedContainerName, deletedContainerVersion: values.deletedContainerVersion)
    }

    public var values: Values { .init(clientRequestId: clientRequestId, deletedContainerName: deletedContainerName, deletedContainerVersion: deletedContainerVersion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.RestoreHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-deleted-container-name")
        public var deletedContainerName: String?
        @Named("x-ms-deleted-container-version")
        public var deletedContainerVersion: String?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, deletedContainerName: String? = nil, deletedContainerVersion: String? = nil) {
            self.clientRequestId = clientRequestId
            self.deletedContainerName = deletedContainerName
            self.deletedContainerVersion = deletedContainerVersion
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateSessionHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateSessionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateSession.AuthenticationType {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateSession {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    authenticationType: try XML.Member("AuthenticationType", MicrosoftAzureStorageBlobContracts1.Request.CreateSession.AuthenticationType.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("AuthenticationType", MicrosoftAzureStorageBlobContracts1.Request.CreateSession.AuthenticationType.markup).write(value.authenticationType, into: &xml)
            }
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateSession {
    public enum AuthenticationType: String, Hashable, Sendable, XML.Coded, CustomStringConvertible {
        case hmac = "HMAC"
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateHeaders.Values.BlobPublicAccess {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateHeaders.Values {
    public enum BlobPublicAccess: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case blob
        case container
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-blob-public-access", "x-ms-default-encryption-scope", "x-ms-deny-encryption-scope-override"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-ms-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            blobPublicAccess: values.blobPublicAccess,
            defaultEncryptionScope: values.defaultEncryptionScope,
            denyEncryptionScopeOverride: values.denyEncryptionScopeOverride,
            metadata: prefixed["x-ms-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(clientRequestId: clientRequestId, blobPublicAccess: blobPublicAccess, defaultEncryptionScope: defaultEncryptionScope, denyEncryptionScopeOverride: denyEncryptionScopeOverride)
    }

    public var prefixed: [String: [String: String]] { ["x-ms-meta-": metadata] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-blob-public-access")
        public var blobPublicAccess: MicrosoftAzureStorageBlobContracts1.Request.CreateHeaders.Values.BlobPublicAccess?
        @Named("x-ms-default-encryption-scope")
        public var defaultEncryptionScope: String?
        @Named("x-ms-deny-encryption-scope-override")
        public var denyEncryptionScopeOverride: Bool?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            blobPublicAccess: MicrosoftAzureStorageBlobContracts1.Request.CreateHeaders.Values.BlobPublicAccess? = nil,
            defaultEncryptionScope: String? = nil,
            denyEncryptionScopeOverride: Bool? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.blobPublicAccess = blobPublicAccess
            self.defaultEncryptionScope = defaultEncryptionScope
            self.denyEncryptionScopeOverride = denyEncryptionScopeOverride
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesQueryHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQueryHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQuery {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    logging: try XML.Member("Logging", Microsoft.Azure.Storage.Blob.Logging.markup).optional(in: xml),
                    hourMetrics: try XML.Member("HourMetrics", Microsoft.Azure.Storage.Blob.Metrics.markup).optional(in: xml),
                    minuteMetrics: try XML.Member("MinuteMetrics", Microsoft.Azure.Storage.Blob.Metrics.markup).optional(in: xml),
                    cors: try XML.Member("Cors", XML.Coder.list("Cors", Microsoft.Azure.Storage.Blob.CorsRule.markup)).optional(in: xml),
                    defaultServiceVersion: try XML.Member("DefaultServiceVersion", String.markup).optional(in: xml),
                    deleteRetentionPolicy: try XML.Member("DeleteRetentionPolicy", Microsoft.Azure.Storage.Blob.RetentionPolicy.markup).optional(in: xml),
                    staticWebsite: try XML.Member("StaticWebsite", Microsoft.Azure.Storage.Blob.StaticWebsite.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Logging", Microsoft.Azure.Storage.Blob.Logging.markup).write(value.logging, into: &xml)
                try XML.Member("HourMetrics", Microsoft.Azure.Storage.Blob.Metrics.markup).write(value.hourMetrics, into: &xml)
                try XML.Member("MinuteMetrics", Microsoft.Azure.Storage.Blob.Metrics.markup).write(value.minuteMetrics, into: &xml)
                try XML.Member("Cors", XML.Coder.list("Cors", Microsoft.Azure.Storage.Blob.CorsRule.markup)).write(value.cors, into: &xml)
                try XML.Member("DefaultServiceVersion", String.markup).write(value.defaultServiceVersion, into: &xml)
                try XML.Member("DeleteRetentionPolicy", Microsoft.Azure.Storage.Blob.RetentionPolicy.markup).write(value.deleteRetentionPolicy, into: &xml)
                try XML.Member("StaticWebsite", Microsoft.Azure.Storage.Blob.StaticWebsite.markup).write(value.staticWebsite, into: &xml)
            }
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetStatisticsHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetStatisticsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKeyHeaders {
    public static var names: [String] { ["x-ms-client-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKeyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientRequestId = clientRequestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKey {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    start: try XML.Member("Start", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).required(in: xml),
                    expiry: try XML.Member("Expiry", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).required(in: xml),
                    delegatedUserTid: try XML.Member("DelegatedUserTid", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Start", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.start, into: &xml)
                try XML.Member("Expiry", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.expiry, into: &xml)
                try XML.Member("DelegatedUserTid", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)).write(value.delegatedUserTid, into: &xml)
            }
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerQueryHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-lease-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId, leaseId: values.leaseId)
    }

    public var values: Values { .init(clientRequestId: clientRequestId, leaseId: leaseId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, leaseId: String? = nil) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.DownloadHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "range": range as Any,
                "leaseId": leaseId as Any,
                "rangeGetContentMd5": rangeGetContentMd5 as Any,
                "rangeGetContentCrc64": rangeGetContentCrc64 as Any,
                "structuredBody": structuredBody as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "ifTags": ifTags as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.DownloadHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "Range",
            "x-ms-lease-id",
            "x-ms-range-get-content-md5",
            "x-ms-range-get-content-crc64",
            "x-ms-structured-body",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "x-ms-if-tags",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            range: values.range,
            leaseId: values.leaseId,
            rangeGetContentMd5: values.rangeGetContentMd5,
            rangeGetContentCrc64: values.rangeGetContentCrc64,
            structuredBody: values.structuredBody,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            ifTags: values.ifTags,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            range: range,
            leaseId: leaseId,
            rangeGetContentMd5: rangeGetContentMd5,
            rangeGetContentCrc64: rangeGetContentCrc64,
            structuredBody: structuredBody,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            ifTags: ifTags,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.DownloadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Range")
        public var range: String?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-range-get-content-md5")
        public var rangeGetContentMd5: Bool?
        @Named("x-ms-range-get-content-crc64")
        public var rangeGetContentCrc64: Bool?
        @Named("x-ms-structured-body")
        public var structuredBody: String?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            range: String? = nil,
            leaseId: String? = nil,
            rangeGetContentMd5: Bool? = nil,
            rangeGetContentCrc64: Bool? = nil,
            structuredBody: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            ifTags: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.range = range
            self.leaseId = leaseId
            self.rangeGetContentMd5 = rangeGetContentMd5
            self.rangeGetContentCrc64 = rangeGetContentCrc64
            self.structuredBody = structuredBody
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.ifTags = ifTags
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.DownloadHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "range": range as Any,
                "leaseId": leaseId as Any,
                "rangeGetContentMd5": rangeGetContentMd5 as Any,
                "rangeGetContentCrc64": rangeGetContentCrc64 as Any,
                "structuredBody": structuredBody as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "ifTags": ifTags as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.AccessTier {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.ImmutabilityPolicyMode {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.CopySourceTagOption {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values {
    public enum AccessTier: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case p4 = "P4"
        case p6 = "P6"
        case p10 = "P10"
        case p15 = "P15"
        case p20 = "P20"
        case p30 = "P30"
        case p40 = "P40"
        case p50 = "P50"
        case p60 = "P60"
        case p70 = "P70"
        case p80 = "P80"
        case hot = "Hot"
        case cool = "Cool"
        case archive = "Archive"
        case premium = "Premium"
        case cold = "Cold"
        case smart = "Smart"
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values {
    public enum ImmutabilityPolicyMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mutable
        case locked
        case unlocked
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values {
    public enum CopySourceTagOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case replace = "REPLACE"
        case copy = "COPY"
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "copySource": copySource as Any,
                "clientRequestId": clientRequestId as Any,
                "accessTier": accessTier as Any,
                "sourceIfModifiedSince": sourceIfModifiedSince as Any,
                "sourceIfUnmodifiedSince": sourceIfUnmodifiedSince as Any,
                "sourceIfMatch": sourceIfMatch as Any,
                "sourceIfNoneMatch": sourceIfNoneMatch as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "leaseId": leaseId as Any,
                "sourceContentMd5": sourceContentMd5 as Any,
                "tags": tags as Any,
                "immutabilityPolicyUntilDate": immutabilityPolicyUntilDate as Any,
                "immutabilityPolicyMode": immutabilityPolicyMode as Any,
                "legalHold": legalHold as Any,
                "copySourceAuthorization": copySourceAuthorization.map { _ in "hidden" } as Any,
                "encryptionScope": encryptionScope as Any,
                "copySourceTagOption": copySourceTagOption as Any,
                "fileRequestIntent": fileRequestIntent as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "x-ms-access-tier",
            "x-ms-source-if-modified-since",
            "x-ms-source-if-unmodified-since",
            "x-ms-source-if-match",
            "x-ms-source-if-none-match",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
            "x-ms-copy-source",
            "x-ms-lease-id",
            "x-ms-source-content-md5",
            "x-ms-tags",
            "x-ms-immutability-policy-until-date",
            "x-ms-immutability-policy-mode",
            "x-ms-legal-hold",
            "x-ms-copy-source-authorization",
            "x-ms-encryption-scope",
            "x-ms-copy-source-tag-option",
            "x-ms-file-request-intent",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-ms-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            copySource: values.copySource,
            clientRequestId: values.clientRequestId,
            accessTier: values.accessTier,
            sourceIfModifiedSince: values.sourceIfModifiedSince,
            sourceIfUnmodifiedSince: values.sourceIfUnmodifiedSince,
            sourceIfMatch: values.sourceIfMatch,
            sourceIfNoneMatch: values.sourceIfNoneMatch,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags,
            leaseId: values.leaseId,
            sourceContentMd5: values.sourceContentMd5,
            tags: values.tags,
            immutabilityPolicyUntilDate: values.immutabilityPolicyUntilDate,
            immutabilityPolicyMode: values.immutabilityPolicyMode,
            legalHold: values.legalHold,
            copySourceAuthorization: values.copySourceAuthorization,
            encryptionScope: values.encryptionScope,
            copySourceTagOption: values.copySourceTagOption,
            fileRequestIntent: values.fileRequestIntent,
            metadata: prefixed["x-ms-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            copySource: copySource,
            clientRequestId: clientRequestId,
            accessTier: accessTier,
            sourceIfModifiedSince: sourceIfModifiedSince,
            sourceIfUnmodifiedSince: sourceIfUnmodifiedSince,
            sourceIfMatch: sourceIfMatch,
            sourceIfNoneMatch: sourceIfNoneMatch,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags,
            leaseId: leaseId,
            sourceContentMd5: sourceContentMd5,
            tags: tags,
            immutabilityPolicyUntilDate: immutabilityPolicyUntilDate,
            immutabilityPolicyMode: immutabilityPolicyMode,
            legalHold: legalHold,
            copySourceAuthorization: copySourceAuthorization,
            encryptionScope: encryptionScope,
            copySourceTagOption: copySourceTagOption,
            fileRequestIntent: fileRequestIntent
        )
    }

    public var prefixed: [String: [String: String]] { ["x-ms-meta-": metadata] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-copy-source")
        public var copySource: String
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-access-tier")
        public var accessTier: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.AccessTier?
        @Named("x-ms-source-if-modified-since")
        public var sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-source-if-unmodified-since")
        public var sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-source-if-match")
        public var sourceIfMatch: String?
        @Named("x-ms-source-if-none-match")
        public var sourceIfNoneMatch: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-source-content-md5")
        public var sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-tags")
        public var tags: String?
        @Named("x-ms-immutability-policy-until-date")
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-immutability-policy-mode")
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.ImmutabilityPolicyMode?
        @Named("x-ms-legal-hold")
        public var legalHold: Bool?
        @Named("x-ms-copy-source-authorization")
        public var copySourceAuthorization: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-copy-source-tag-option")
        public var copySourceTagOption: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.CopySourceTagOption?
        @Named("x-ms-file-request-intent")
        public var fileRequestIntent: String?

        public init(
            copySource: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accessTier: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.AccessTier? = nil,
            sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfMatch: String? = nil,
            sourceIfNoneMatch: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            leaseId: String? = nil,
            sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            tags: String? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.ImmutabilityPolicyMode? = nil,
            legalHold: Bool? = nil,
            copySourceAuthorization: String? = nil,
            encryptionScope: String? = nil,
            copySourceTagOption: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.CopySourceTagOption? = nil,
            fileRequestIntent: String? = nil
        ) {
            self.copySource = copySource
            self.clientRequestId = clientRequestId
            self.accessTier = accessTier
            self.sourceIfModifiedSince = sourceIfModifiedSince
            self.sourceIfUnmodifiedSince = sourceIfUnmodifiedSince
            self.sourceIfMatch = sourceIfMatch
            self.sourceIfNoneMatch = sourceIfNoneMatch
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.leaseId = leaseId
            self.sourceContentMd5 = sourceContentMd5
            self.tags = tags
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.legalHold = legalHold
            self.copySourceAuthorization = copySourceAuthorization
            self.encryptionScope = encryptionScope
            self.copySourceTagOption = copySourceTagOption
            self.fileRequestIntent = fileRequestIntent
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "copySource": copySource as Any,
                "clientRequestId": clientRequestId as Any,
                "accessTier": accessTier as Any,
                "sourceIfModifiedSince": sourceIfModifiedSince as Any,
                "sourceIfUnmodifiedSince": sourceIfUnmodifiedSince as Any,
                "sourceIfMatch": sourceIfMatch as Any,
                "sourceIfNoneMatch": sourceIfNoneMatch as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "leaseId": leaseId as Any,
                "sourceContentMd5": sourceContentMd5 as Any,
                "tags": tags as Any,
                "immutabilityPolicyUntilDate": immutabilityPolicyUntilDate as Any,
                "immutabilityPolicyMode": immutabilityPolicyMode as Any,
                "legalHold": legalHold as Any,
                "copySourceAuthorization": copySourceAuthorization.map { _ in "hidden" } as Any,
                "encryptionScope": encryptionScope as Any,
                "copySourceTagOption": copySourceTagOption as Any,
                "fileRequestIntent": fileRequestIntent as Any,
                "metadata": metadata as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobHeaders.Values.DeleteSnapshots {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobHeaders.Values {
    public enum DeleteSnapshots: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case only
        case include
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "x-ms-lease-id",
            "x-ms-delete-snapshots",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
            "x-ms-access-tier-if-modified-since",
            "x-ms-access-tier-if-unmodified-since",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            leaseId: values.leaseId,
            deleteSnapshots: values.deleteSnapshots,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags,
            accessTierIfModifiedSince: values.accessTierIfModifiedSince,
            accessTierIfUnmodifiedSince: values.accessTierIfUnmodifiedSince
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            leaseId: leaseId,
            deleteSnapshots: deleteSnapshots,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags,
            accessTierIfModifiedSince: accessTierIfModifiedSince,
            accessTierIfUnmodifiedSince: accessTierIfUnmodifiedSince
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-delete-snapshots")
        public var deleteSnapshots: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobHeaders.Values.DeleteSnapshots?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("x-ms-access-tier-if-modified-since")
        public var accessTierIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-access-tier-if-unmodified-since")
        public var accessTierIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            deleteSnapshots: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobHeaders.Values.DeleteSnapshots? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            accessTierIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accessTierIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.deleteSnapshots = deleteSnapshots
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.accessTierIfModifiedSince = accessTierIfModifiedSince
            self.accessTierIfUnmodifiedSince = accessTierIfUnmodifiedSince
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "leaseId": leaseId as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "x-ms-lease-id",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            leaseId: values.leaseId,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            leaseId: leaseId,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "leaseId": leaseId as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values.AccessTier {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values.CopySourceTagOption {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values.XMsBlobType {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values {
    public enum AccessTier: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case p4 = "P4"
        case p6 = "P6"
        case p10 = "P10"
        case p15 = "P15"
        case p20 = "P20"
        case p30 = "P30"
        case p40 = "P40"
        case p50 = "P50"
        case p60 = "P60"
        case p70 = "P70"
        case p80 = "P80"
        case hot = "Hot"
        case cool = "Cool"
        case archive = "Archive"
        case premium = "Premium"
        case cold = "Cold"
        case smart = "Smart"
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values {
    public enum CopySourceTagOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case replace = "REPLACE"
        case copy = "COPY"
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values {
    public enum XMsBlobType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case blockBlob = "BlockBlob"
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "copySource": copySource as Any,
                "clientRequestId": clientRequestId as Any,
                "contentMd5": contentMd5 as Any,
                "blobContentType": blobContentType as Any,
                "blobContentEncoding": blobContentEncoding as Any,
                "blobContentLanguage": blobContentLanguage as Any,
                "blobContentMd5": blobContentMd5 as Any,
                "blobCacheControl": blobCacheControl as Any,
                "leaseId": leaseId as Any,
                "blobContentDisposition": blobContentDisposition as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "accessTier": accessTier as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "sourceIfModifiedSince": sourceIfModifiedSince as Any,
                "sourceIfUnmodifiedSince": sourceIfUnmodifiedSince as Any,
                "sourceIfMatch": sourceIfMatch as Any,
                "sourceIfNoneMatch": sourceIfNoneMatch as Any,
                "sourceIfTags": sourceIfTags as Any,
                "sourceContentMd5": sourceContentMd5 as Any,
                "tags": tags as Any,
                "copySourceBlobProperties": copySourceBlobProperties as Any,
                "copySourceAuthorization": copySourceAuthorization.map { _ in "hidden" } as Any,
                "copySourceTagOption": copySourceTagOption as Any,
                "fileRequestIntent": fileRequestIntent as Any,
                "sourceEncryptionKey": sourceEncryptionKey.map { _ in "hidden" } as Any,
                "sourceEncryptionKeySha256": sourceEncryptionKeySha256 as Any,
                "sourceEncryptionAlgorithm": sourceEncryptionAlgorithm as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "Content-MD5",
            "x-ms-blob-content-type",
            "x-ms-blob-content-encoding",
            "x-ms-blob-content-language",
            "x-ms-blob-content-md5",
            "x-ms-blob-cache-control",
            "x-ms-lease-id",
            "x-ms-blob-content-disposition",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "x-ms-encryption-scope",
            "x-ms-access-tier",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
            "x-ms-source-if-modified-since",
            "x-ms-source-if-unmodified-since",
            "x-ms-source-if-match",
            "x-ms-source-if-none-match",
            "x-ms-source-if-tags",
            "x-ms-source-content-md5",
            "x-ms-tags",
            "x-ms-copy-source",
            "x-ms-copy-source-blob-properties",
            "x-ms-copy-source-authorization",
            "x-ms-copy-source-tag-option",
            "x-ms-blob-type",
            "x-ms-file-request-intent",
            "x-ms-source-encryption-key",
            "x-ms-source-encryption-key-sha256",
            "x-ms-source-encryption-algorithm",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-ms-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            copySource: values.copySource,
            clientRequestId: values.clientRequestId,
            contentMd5: values.contentMd5,
            blobContentType: values.blobContentType,
            blobContentEncoding: values.blobContentEncoding,
            blobContentLanguage: values.blobContentLanguage,
            blobContentMd5: values.blobContentMd5,
            blobCacheControl: values.blobCacheControl,
            leaseId: values.leaseId,
            blobContentDisposition: values.blobContentDisposition,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            encryptionScope: values.encryptionScope,
            accessTier: values.accessTier,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags,
            sourceIfModifiedSince: values.sourceIfModifiedSince,
            sourceIfUnmodifiedSince: values.sourceIfUnmodifiedSince,
            sourceIfMatch: values.sourceIfMatch,
            sourceIfNoneMatch: values.sourceIfNoneMatch,
            sourceIfTags: values.sourceIfTags,
            sourceContentMd5: values.sourceContentMd5,
            tags: values.tags,
            copySourceBlobProperties: values.copySourceBlobProperties,
            copySourceAuthorization: values.copySourceAuthorization,
            copySourceTagOption: values.copySourceTagOption,
            fileRequestIntent: values.fileRequestIntent,
            sourceEncryptionKey: values.sourceEncryptionKey,
            sourceEncryptionKeySha256: values.sourceEncryptionKeySha256,
            sourceEncryptionAlgorithm: values.sourceEncryptionAlgorithm,
            metadata: prefixed["x-ms-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            copySource: copySource,
            clientRequestId: clientRequestId,
            contentMd5: contentMd5,
            blobContentType: blobContentType,
            blobContentEncoding: blobContentEncoding,
            blobContentLanguage: blobContentLanguage,
            blobContentMd5: blobContentMd5,
            blobCacheControl: blobCacheControl,
            leaseId: leaseId,
            blobContentDisposition: blobContentDisposition,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            encryptionScope: encryptionScope,
            accessTier: accessTier,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags,
            sourceIfModifiedSince: sourceIfModifiedSince,
            sourceIfUnmodifiedSince: sourceIfUnmodifiedSince,
            sourceIfMatch: sourceIfMatch,
            sourceIfNoneMatch: sourceIfNoneMatch,
            sourceIfTags: sourceIfTags,
            sourceContentMd5: sourceContentMd5,
            tags: tags,
            copySourceBlobProperties: copySourceBlobProperties,
            copySourceAuthorization: copySourceAuthorization,
            copySourceTagOption: copySourceTagOption,
            fileRequestIntent: fileRequestIntent,
            sourceEncryptionKey: sourceEncryptionKey,
            sourceEncryptionKeySha256: sourceEncryptionKeySha256,
            sourceEncryptionAlgorithm: sourceEncryptionAlgorithm
        )
    }

    public var prefixed: [String: [String: String]] { ["x-ms-meta-": metadata] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-copy-source")
        public var copySource: String
        @Named("x-ms-blob-type")
        public let blobType: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values.XMsBlobType
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-blob-content-type")
        public var blobContentType: String?
        @Named("x-ms-blob-content-encoding")
        public var blobContentEncoding: String?
        @Named("x-ms-blob-content-language")
        public var blobContentLanguage: String?
        @Named("x-ms-blob-content-md5")
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-blob-cache-control")
        public var blobCacheControl: String?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-blob-content-disposition")
        public var blobContentDisposition: String?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-access-tier")
        public var accessTier: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values.AccessTier?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("x-ms-source-if-modified-since")
        public var sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-source-if-unmodified-since")
        public var sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-source-if-match")
        public var sourceIfMatch: String?
        @Named("x-ms-source-if-none-match")
        public var sourceIfNoneMatch: String?
        @Named("x-ms-source-if-tags")
        public var sourceIfTags: String?
        @Named("x-ms-source-content-md5")
        public var sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-tags")
        public var tags: String?
        @Named("x-ms-copy-source-blob-properties")
        public var copySourceBlobProperties: Bool?
        @Named("x-ms-copy-source-authorization")
        public var copySourceAuthorization: String?
        @Named("x-ms-copy-source-tag-option")
        public var copySourceTagOption: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values.CopySourceTagOption?
        @Named("x-ms-file-request-intent")
        public var fileRequestIntent: String?
        @Named("x-ms-source-encryption-key")
        public var sourceEncryptionKey: String?
        @Named("x-ms-source-encryption-key-sha256")
        public var sourceEncryptionKeySha256: String?
        @Named("x-ms-source-encryption-algorithm")
        public var sourceEncryptionAlgorithm: String?

        @inline(never)
        public init(
            copySource: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobContentType: String? = nil,
            blobContentEncoding: String? = nil,
            blobContentLanguage: String? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobCacheControl: String? = nil,
            leaseId: String? = nil,
            blobContentDisposition: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            accessTier: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values.AccessTier? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfMatch: String? = nil,
            sourceIfNoneMatch: String? = nil,
            sourceIfTags: String? = nil,
            sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            tags: String? = nil,
            copySourceBlobProperties: Bool? = nil,
            copySourceAuthorization: String? = nil,
            copySourceTagOption: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values.CopySourceTagOption? = nil,
            fileRequestIntent: String? = nil,
            sourceEncryptionKey: String? = nil,
            sourceEncryptionKeySha256: String? = nil,
            sourceEncryptionAlgorithm: String? = nil
        ) {
            self.copySource = copySource
            self.clientRequestId = clientRequestId
            self.contentMd5 = contentMd5
            self.blobContentType = blobContentType
            self.blobContentEncoding = blobContentEncoding
            self.blobContentLanguage = blobContentLanguage
            self.blobContentMd5 = blobContentMd5
            self.blobCacheControl = blobCacheControl
            self.leaseId = leaseId
            self.blobContentDisposition = blobContentDisposition
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.accessTier = accessTier
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.sourceIfModifiedSince = sourceIfModifiedSince
            self.sourceIfUnmodifiedSince = sourceIfUnmodifiedSince
            self.sourceIfMatch = sourceIfMatch
            self.sourceIfNoneMatch = sourceIfNoneMatch
            self.sourceIfTags = sourceIfTags
            self.sourceContentMd5 = sourceContentMd5
            self.tags = tags
            self.copySourceBlobProperties = copySourceBlobProperties
            self.copySourceAuthorization = copySourceAuthorization
            self.copySourceTagOption = copySourceTagOption
            self.fileRequestIntent = fileRequestIntent
            self.sourceEncryptionKey = sourceEncryptionKey
            self.sourceEncryptionKeySha256 = sourceEncryptionKeySha256
            self.sourceEncryptionAlgorithm = sourceEncryptionAlgorithm
            self.blobType = .blockBlob
        }

        private init(
            copySource: String,
            blobType: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values.XMsBlobType,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes?,
            blobContentType: String?,
            blobContentEncoding: String?,
            blobContentLanguage: String?,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?,
            blobCacheControl: String?,
            leaseId: String?,
            blobContentDisposition: String?,
            encryptionKey: String?,
            encryptionKeySha256: String?,
            encryptionAlgorithm: String?,
            encryptionScope: String?,
            accessTier: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values.AccessTier?,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?,
            ifNoneMatch: String?,
            ifMatch: String?,
            ifTags: String?,
            sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?,
            sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?,
            sourceIfMatch: String?,
            sourceIfNoneMatch: String?,
            sourceIfTags: String?,
            sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes?,
            tags: String?,
            copySourceBlobProperties: Bool?,
            copySourceAuthorization: String?,
            copySourceTagOption: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values.CopySourceTagOption?,
            fileRequestIntent: String?,
            sourceEncryptionKey: String?,
            sourceEncryptionKeySha256: String?,
            sourceEncryptionAlgorithm: String?
        ) {
            self.copySource = copySource
            self.blobType = blobType
            self.clientRequestId = clientRequestId
            self.contentMd5 = contentMd5
            self.blobContentType = blobContentType
            self.blobContentEncoding = blobContentEncoding
            self.blobContentLanguage = blobContentLanguage
            self.blobContentMd5 = blobContentMd5
            self.blobCacheControl = blobCacheControl
            self.leaseId = leaseId
            self.blobContentDisposition = blobContentDisposition
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.accessTier = accessTier
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.sourceIfModifiedSince = sourceIfModifiedSince
            self.sourceIfUnmodifiedSince = sourceIfUnmodifiedSince
            self.sourceIfMatch = sourceIfMatch
            self.sourceIfNoneMatch = sourceIfNoneMatch
            self.sourceIfTags = sourceIfTags
            self.sourceContentMd5 = sourceContentMd5
            self.tags = tags
            self.copySourceBlobProperties = copySourceBlobProperties
            self.copySourceAuthorization = copySourceAuthorization
            self.copySourceTagOption = copySourceTagOption
            self.fileRequestIntent = fileRequestIntent
            self.sourceEncryptionKey = sourceEncryptionKey
            self.sourceEncryptionKeySha256 = sourceEncryptionKeySha256
            self.sourceEncryptionAlgorithm = sourceEncryptionAlgorithm
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "copySource": copySource as Any,
                "clientRequestId": clientRequestId as Any,
                "contentMd5": contentMd5 as Any,
                "blobContentType": blobContentType as Any,
                "blobContentEncoding": blobContentEncoding as Any,
                "blobContentLanguage": blobContentLanguage as Any,
                "blobContentMd5": blobContentMd5 as Any,
                "blobCacheControl": blobCacheControl as Any,
                "leaseId": leaseId as Any,
                "blobContentDisposition": blobContentDisposition as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "accessTier": accessTier as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "sourceIfModifiedSince": sourceIfModifiedSince as Any,
                "sourceIfUnmodifiedSince": sourceIfUnmodifiedSince as Any,
                "sourceIfMatch": sourceIfMatch as Any,
                "sourceIfNoneMatch": sourceIfNoneMatch as Any,
                "sourceIfTags": sourceIfTags as Any,
                "sourceContentMd5": sourceContentMd5 as Any,
                "tags": tags as Any,
                "copySourceBlobProperties": copySourceBlobProperties as Any,
                "copySourceAuthorization": copySourceAuthorization.map { _ in "hidden" } as Any,
                "copySourceTagOption": copySourceTagOption as Any,
                "fileRequestIntent": fileRequestIntent as Any,
                "sourceEncryptionKey": sourceEncryptionKey.map { _ in "hidden" } as Any,
                "sourceEncryptionKeySha256": sourceEncryptionKeySha256 as Any,
                "sourceEncryptionAlgorithm": sourceEncryptionAlgorithm as Any,
                "metadata": metadata as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values.ImmutabilityPolicyMode {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values.AccessTier {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values {
    public enum ImmutabilityPolicyMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mutable
        case locked
        case unlocked
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values {
    public enum AccessTier: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case p4 = "P4"
        case p6 = "P6"
        case p10 = "P10"
        case p15 = "P15"
        case p20 = "P20"
        case p30 = "P30"
        case p40 = "P40"
        case p50 = "P50"
        case p60 = "P60"
        case p70 = "P70"
        case p80 = "P80"
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "blobContentLength": blobContentLength as Any,
                "clientRequestId": clientRequestId as Any,
                "blobContentType": blobContentType as Any,
                "blobContentEncoding": blobContentEncoding as Any,
                "blobContentLanguage": blobContentLanguage as Any,
                "blobContentMd5": blobContentMd5 as Any,
                "blobCacheControl": blobCacheControl as Any,
                "leaseId": leaseId as Any,
                "blobContentDisposition": blobContentDisposition as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "tags": tags as Any,
                "immutabilityPolicyUntilDate": immutabilityPolicyUntilDate as Any,
                "immutabilityPolicyMode": immutabilityPolicyMode as Any,
                "legalHold": legalHold as Any,
                "accessTier": accessTier as Any,
                "blobSequenceNumber": blobSequenceNumber as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "x-ms-blob-content-type",
            "x-ms-blob-content-encoding",
            "x-ms-blob-content-language",
            "x-ms-blob-content-md5",
            "x-ms-blob-cache-control",
            "x-ms-lease-id",
            "x-ms-blob-content-disposition",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "x-ms-encryption-scope",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
            "x-ms-tags",
            "x-ms-immutability-policy-until-date",
            "x-ms-immutability-policy-mode",
            "x-ms-legal-hold",
            "x-ms-access-tier",
            "x-ms-blob-content-length",
            "x-ms-blob-sequence-number",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-ms-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            blobContentLength: values.blobContentLength,
            clientRequestId: values.clientRequestId,
            blobContentType: values.blobContentType,
            blobContentEncoding: values.blobContentEncoding,
            blobContentLanguage: values.blobContentLanguage,
            blobContentMd5: values.blobContentMd5,
            blobCacheControl: values.blobCacheControl,
            leaseId: values.leaseId,
            blobContentDisposition: values.blobContentDisposition,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            encryptionScope: values.encryptionScope,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags,
            tags: values.tags,
            immutabilityPolicyUntilDate: values.immutabilityPolicyUntilDate,
            immutabilityPolicyMode: values.immutabilityPolicyMode,
            legalHold: values.legalHold,
            accessTier: values.accessTier,
            blobSequenceNumber: values.blobSequenceNumber,
            metadata: prefixed["x-ms-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            blobContentLength: blobContentLength,
            clientRequestId: clientRequestId,
            blobContentType: blobContentType,
            blobContentEncoding: blobContentEncoding,
            blobContentLanguage: blobContentLanguage,
            blobContentMd5: blobContentMd5,
            blobCacheControl: blobCacheControl,
            leaseId: leaseId,
            blobContentDisposition: blobContentDisposition,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            encryptionScope: encryptionScope,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags,
            tags: tags,
            immutabilityPolicyUntilDate: immutabilityPolicyUntilDate,
            immutabilityPolicyMode: immutabilityPolicyMode,
            legalHold: legalHold,
            accessTier: accessTier,
            blobSequenceNumber: blobSequenceNumber
        )
    }

    public var prefixed: [String: [String: String]] { ["x-ms-meta-": metadata] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-blob-content-length")
        public var blobContentLength: Int64
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-blob-content-type")
        public var blobContentType: String?
        @Named("x-ms-blob-content-encoding")
        public var blobContentEncoding: String?
        @Named("x-ms-blob-content-language")
        public var blobContentLanguage: String?
        @Named("x-ms-blob-content-md5")
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-blob-cache-control")
        public var blobCacheControl: String?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-blob-content-disposition")
        public var blobContentDisposition: String?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("x-ms-tags")
        public var tags: String?
        @Named("x-ms-immutability-policy-until-date")
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-immutability-policy-mode")
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values.ImmutabilityPolicyMode?
        @Named("x-ms-legal-hold")
        public var legalHold: Bool?
        @Named("x-ms-access-tier")
        public var accessTier: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values.AccessTier?
        @Named("x-ms-blob-sequence-number")
        public var blobSequenceNumber: Int64?

        public init(
            blobContentLength: Int64,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            blobContentType: String? = nil,
            blobContentEncoding: String? = nil,
            blobContentLanguage: String? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobCacheControl: String? = nil,
            leaseId: String? = nil,
            blobContentDisposition: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            tags: String? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values.ImmutabilityPolicyMode? = nil,
            legalHold: Bool? = nil,
            accessTier: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values.AccessTier? = nil,
            blobSequenceNumber: Int64? = nil
        ) {
            self.blobContentLength = blobContentLength
            self.clientRequestId = clientRequestId
            self.blobContentType = blobContentType
            self.blobContentEncoding = blobContentEncoding
            self.blobContentLanguage = blobContentLanguage
            self.blobContentMd5 = blobContentMd5
            self.blobCacheControl = blobCacheControl
            self.leaseId = leaseId
            self.blobContentDisposition = blobContentDisposition
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.tags = tags
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.legalHold = legalHold
            self.accessTier = accessTier
            self.blobSequenceNumber = blobSequenceNumber
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "blobContentLength": blobContentLength as Any,
                "clientRequestId": clientRequestId as Any,
                "blobContentType": blobContentType as Any,
                "blobContentEncoding": blobContentEncoding as Any,
                "blobContentLanguage": blobContentLanguage as Any,
                "blobContentMd5": blobContentMd5 as Any,
                "blobCacheControl": blobCacheControl as Any,
                "leaseId": leaseId as Any,
                "blobContentDisposition": blobContentDisposition as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "tags": tags as Any,
                "immutabilityPolicyUntilDate": immutabilityPolicyUntilDate as Any,
                "immutabilityPolicyMode": immutabilityPolicyMode as Any,
                "legalHold": legalHold as Any,
                "accessTier": accessTier as Any,
                "blobSequenceNumber": blobSequenceNumber as Any,
                "metadata": metadata as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.AccessTier {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.RehydratePriority {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.ImmutabilityPolicyMode {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values {
    public enum AccessTier: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case p4 = "P4"
        case p6 = "P6"
        case p10 = "P10"
        case p15 = "P15"
        case p20 = "P20"
        case p30 = "P30"
        case p40 = "P40"
        case p50 = "P50"
        case p60 = "P60"
        case p70 = "P70"
        case p80 = "P80"
        case hot = "Hot"
        case cool = "Cool"
        case archive = "Archive"
        case premium = "Premium"
        case cold = "Cold"
        case smart = "Smart"
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values {
    public enum RehydratePriority: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case high = "High"
        case standard = "Standard"
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values {
    public enum ImmutabilityPolicyMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mutable
        case locked
        case unlocked
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "x-ms-access-tier",
            "x-ms-rehydrate-priority",
            "x-ms-source-if-modified-since",
            "x-ms-source-if-unmodified-since",
            "x-ms-source-if-match",
            "x-ms-source-if-none-match",
            "x-ms-source-if-tags",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
            "x-ms-copy-source",
            "x-ms-lease-id",
            "x-ms-tags",
            "x-ms-seal-blob",
            "x-ms-immutability-policy-until-date",
            "x-ms-immutability-policy-mode",
            "x-ms-legal-hold",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-ms-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            copySource: values.copySource,
            clientRequestId: values.clientRequestId,
            accessTier: values.accessTier,
            rehydratePriority: values.rehydratePriority,
            sourceIfModifiedSince: values.sourceIfModifiedSince,
            sourceIfUnmodifiedSince: values.sourceIfUnmodifiedSince,
            sourceIfMatch: values.sourceIfMatch,
            sourceIfNoneMatch: values.sourceIfNoneMatch,
            sourceIfTags: values.sourceIfTags,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags,
            leaseId: values.leaseId,
            tags: values.tags,
            sealBlob: values.sealBlob,
            immutabilityPolicyUntilDate: values.immutabilityPolicyUntilDate,
            immutabilityPolicyMode: values.immutabilityPolicyMode,
            legalHold: values.legalHold,
            metadata: prefixed["x-ms-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            copySource: copySource,
            clientRequestId: clientRequestId,
            accessTier: accessTier,
            rehydratePriority: rehydratePriority,
            sourceIfModifiedSince: sourceIfModifiedSince,
            sourceIfUnmodifiedSince: sourceIfUnmodifiedSince,
            sourceIfMatch: sourceIfMatch,
            sourceIfNoneMatch: sourceIfNoneMatch,
            sourceIfTags: sourceIfTags,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags,
            leaseId: leaseId,
            tags: tags,
            sealBlob: sealBlob,
            immutabilityPolicyUntilDate: immutabilityPolicyUntilDate,
            immutabilityPolicyMode: immutabilityPolicyMode,
            legalHold: legalHold
        )
    }

    public var prefixed: [String: [String: String]] { ["x-ms-meta-": metadata] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-copy-source")
        public var copySource: String
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-access-tier")
        public var accessTier: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.AccessTier?
        @Named("x-ms-rehydrate-priority")
        public var rehydratePriority: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.RehydratePriority?
        @Named("x-ms-source-if-modified-since")
        public var sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-source-if-unmodified-since")
        public var sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-source-if-match")
        public var sourceIfMatch: String?
        @Named("x-ms-source-if-none-match")
        public var sourceIfNoneMatch: String?
        @Named("x-ms-source-if-tags")
        public var sourceIfTags: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-tags")
        public var tags: String?
        @Named("x-ms-seal-blob")
        public var sealBlob: Bool?
        @Named("x-ms-immutability-policy-until-date")
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-immutability-policy-mode")
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.ImmutabilityPolicyMode?
        @Named("x-ms-legal-hold")
        public var legalHold: Bool?

        public init(
            copySource: String,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accessTier: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.AccessTier? = nil,
            rehydratePriority: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.RehydratePriority? = nil,
            sourceIfModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            sourceIfMatch: String? = nil,
            sourceIfNoneMatch: String? = nil,
            sourceIfTags: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            leaseId: String? = nil,
            tags: String? = nil,
            sealBlob: Bool? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.ImmutabilityPolicyMode? = nil,
            legalHold: Bool? = nil
        ) {
            self.copySource = copySource
            self.clientRequestId = clientRequestId
            self.accessTier = accessTier
            self.rehydratePriority = rehydratePriority
            self.sourceIfModifiedSince = sourceIfModifiedSince
            self.sourceIfUnmodifiedSince = sourceIfUnmodifiedSince
            self.sourceIfMatch = sourceIfMatch
            self.sourceIfNoneMatch = sourceIfNoneMatch
            self.sourceIfTags = sourceIfTags
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.leaseId = leaseId
            self.tags = tags
            self.sealBlob = sealBlob
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.legalHold = legalHold
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders.Values.ImmutabilityPolicyMode {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders.Values {
    public enum ImmutabilityPolicyMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mutable
        case locked
        case unlocked
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "blobContentType": blobContentType as Any,
                "blobContentEncoding": blobContentEncoding as Any,
                "blobContentLanguage": blobContentLanguage as Any,
                "blobContentMd5": blobContentMd5 as Any,
                "blobCacheControl": blobCacheControl as Any,
                "leaseId": leaseId as Any,
                "blobContentDisposition": blobContentDisposition as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "tags": tags as Any,
                "immutabilityPolicyUntilDate": immutabilityPolicyUntilDate as Any,
                "immutabilityPolicyMode": immutabilityPolicyMode as Any,
                "legalHold": legalHold as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "x-ms-blob-content-type",
            "x-ms-blob-content-encoding",
            "x-ms-blob-content-language",
            "x-ms-blob-content-md5",
            "x-ms-blob-cache-control",
            "x-ms-lease-id",
            "x-ms-blob-content-disposition",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "x-ms-encryption-scope",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
            "x-ms-tags",
            "x-ms-immutability-policy-until-date",
            "x-ms-immutability-policy-mode",
            "x-ms-legal-hold",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-ms-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            blobContentType: values.blobContentType,
            blobContentEncoding: values.blobContentEncoding,
            blobContentLanguage: values.blobContentLanguage,
            blobContentMd5: values.blobContentMd5,
            blobCacheControl: values.blobCacheControl,
            leaseId: values.leaseId,
            blobContentDisposition: values.blobContentDisposition,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            encryptionScope: values.encryptionScope,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags,
            tags: values.tags,
            immutabilityPolicyUntilDate: values.immutabilityPolicyUntilDate,
            immutabilityPolicyMode: values.immutabilityPolicyMode,
            legalHold: values.legalHold,
            metadata: prefixed["x-ms-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            blobContentType: blobContentType,
            blobContentEncoding: blobContentEncoding,
            blobContentLanguage: blobContentLanguage,
            blobContentMd5: blobContentMd5,
            blobCacheControl: blobCacheControl,
            leaseId: leaseId,
            blobContentDisposition: blobContentDisposition,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            encryptionScope: encryptionScope,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags,
            tags: tags,
            immutabilityPolicyUntilDate: immutabilityPolicyUntilDate,
            immutabilityPolicyMode: immutabilityPolicyMode,
            legalHold: legalHold
        )
    }

    public var prefixed: [String: [String: String]] { ["x-ms-meta-": metadata] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-blob-content-type")
        public var blobContentType: String?
        @Named("x-ms-blob-content-encoding")
        public var blobContentEncoding: String?
        @Named("x-ms-blob-content-language")
        public var blobContentLanguage: String?
        @Named("x-ms-blob-content-md5")
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-blob-cache-control")
        public var blobCacheControl: String?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-blob-content-disposition")
        public var blobContentDisposition: String?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("x-ms-tags")
        public var tags: String?
        @Named("x-ms-immutability-policy-until-date")
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-immutability-policy-mode")
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders.Values.ImmutabilityPolicyMode?
        @Named("x-ms-legal-hold")
        public var legalHold: Bool?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            blobContentType: String? = nil,
            blobContentEncoding: String? = nil,
            blobContentLanguage: String? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobCacheControl: String? = nil,
            leaseId: String? = nil,
            blobContentDisposition: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            tags: String? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders.Values.ImmutabilityPolicyMode? = nil,
            legalHold: Bool? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.blobContentType = blobContentType
            self.blobContentEncoding = blobContentEncoding
            self.blobContentLanguage = blobContentLanguage
            self.blobContentMd5 = blobContentMd5
            self.blobCacheControl = blobCacheControl
            self.leaseId = leaseId
            self.blobContentDisposition = blobContentDisposition
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.tags = tags
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.legalHold = legalHold
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "blobContentType": blobContentType as Any,
                "blobContentEncoding": blobContentEncoding as Any,
                "blobContentLanguage": blobContentLanguage as Any,
                "blobContentMd5": blobContentMd5 as Any,
                "blobCacheControl": blobCacheControl as Any,
                "leaseId": leaseId as Any,
                "blobContentDisposition": blobContentDisposition as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "tags": tags as Any,
                "immutabilityPolicyUntilDate": immutabilityPolicyUntilDate as Any,
                "immutabilityPolicyMode": immutabilityPolicyMode as Any,
                "legalHold": legalHold as Any,
                "metadata": metadata as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values.AccessTier {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values.ImmutabilityPolicyMode {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values.XMsBlobType {
    public var description: String { rawValue }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values {
    public enum AccessTier: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case p4 = "P4"
        case p6 = "P6"
        case p10 = "P10"
        case p15 = "P15"
        case p20 = "P20"
        case p30 = "P30"
        case p40 = "P40"
        case p50 = "P50"
        case p60 = "P60"
        case p70 = "P70"
        case p80 = "P80"
        case hot = "Hot"
        case cool = "Cool"
        case archive = "Archive"
        case premium = "Premium"
        case cold = "Cold"
        case smart = "Smart"
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values {
    public enum ImmutabilityPolicyMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mutable
        case locked
        case unlocked
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values {
    public enum XMsBlobType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case blockBlob = "BlockBlob"
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "contentMd5": contentMd5 as Any,
                "blobContentType": blobContentType as Any,
                "blobContentEncoding": blobContentEncoding as Any,
                "blobContentLanguage": blobContentLanguage as Any,
                "blobContentMd5": blobContentMd5 as Any,
                "blobCacheControl": blobCacheControl as Any,
                "leaseId": leaseId as Any,
                "blobContentDisposition": blobContentDisposition as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "accessTier": accessTier as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "tags": tags as Any,
                "immutabilityPolicyUntilDate": immutabilityPolicyUntilDate as Any,
                "immutabilityPolicyMode": immutabilityPolicyMode as Any,
                "legalHold": legalHold as Any,
                "contentCrc64": contentCrc64 as Any,
                "structuredBody": structuredBody as Any,
                "structuredContentLength": structuredContentLength as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders {
    public static var names: [String] {
        [
            "x-ms-client-request-id",
            "Content-MD5",
            "x-ms-blob-content-type",
            "x-ms-blob-content-encoding",
            "x-ms-blob-content-language",
            "x-ms-blob-content-md5",
            "x-ms-blob-cache-control",
            "x-ms-lease-id",
            "x-ms-blob-content-disposition",
            "x-ms-encryption-key",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-algorithm",
            "x-ms-encryption-scope",
            "x-ms-access-tier",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "If-None-Match",
            "If-Match",
            "x-ms-if-tags",
            "x-ms-tags",
            "x-ms-immutability-policy-until-date",
            "x-ms-immutability-policy-mode",
            "x-ms-legal-hold",
            "x-ms-content-crc64",
            "x-ms-structured-body",
            "x-ms-structured-content-length",
            "x-ms-blob-type",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-ms-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            clientRequestId: values.clientRequestId,
            contentMd5: values.contentMd5,
            blobContentType: values.blobContentType,
            blobContentEncoding: values.blobContentEncoding,
            blobContentLanguage: values.blobContentLanguage,
            blobContentMd5: values.blobContentMd5,
            blobCacheControl: values.blobCacheControl,
            leaseId: values.leaseId,
            blobContentDisposition: values.blobContentDisposition,
            encryptionKey: values.encryptionKey,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionAlgorithm: values.encryptionAlgorithm,
            encryptionScope: values.encryptionScope,
            accessTier: values.accessTier,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifMatch: values.ifMatch,
            ifTags: values.ifTags,
            tags: values.tags,
            immutabilityPolicyUntilDate: values.immutabilityPolicyUntilDate,
            immutabilityPolicyMode: values.immutabilityPolicyMode,
            legalHold: values.legalHold,
            contentCrc64: values.contentCrc64,
            structuredBody: values.structuredBody,
            structuredContentLength: values.structuredContentLength,
            metadata: prefixed["x-ms-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            clientRequestId: clientRequestId,
            contentMd5: contentMd5,
            blobContentType: blobContentType,
            blobContentEncoding: blobContentEncoding,
            blobContentLanguage: blobContentLanguage,
            blobContentMd5: blobContentMd5,
            blobCacheControl: blobCacheControl,
            leaseId: leaseId,
            blobContentDisposition: blobContentDisposition,
            encryptionKey: encryptionKey,
            encryptionKeySha256: encryptionKeySha256,
            encryptionAlgorithm: encryptionAlgorithm,
            encryptionScope: encryptionScope,
            accessTier: accessTier,
            ifModifiedSince: ifModifiedSince,
            ifUnmodifiedSince: ifUnmodifiedSince,
            ifNoneMatch: ifNoneMatch,
            ifMatch: ifMatch,
            ifTags: ifTags,
            tags: tags,
            immutabilityPolicyUntilDate: immutabilityPolicyUntilDate,
            immutabilityPolicyMode: immutabilityPolicyMode,
            legalHold: legalHold,
            contentCrc64: contentCrc64,
            structuredBody: structuredBody,
            structuredContentLength: structuredContentLength
        )
    }

    public var prefixed: [String: [String: String]] { ["x-ms-meta-": metadata] }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-blob-type")
        public let blobType: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values.XMsBlobType
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-blob-content-type")
        public var blobContentType: String?
        @Named("x-ms-blob-content-encoding")
        public var blobContentEncoding: String?
        @Named("x-ms-blob-content-language")
        public var blobContentLanguage: String?
        @Named("x-ms-blob-content-md5")
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-blob-cache-control")
        public var blobCacheControl: String?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-blob-content-disposition")
        public var blobContentDisposition: String?
        @Named("x-ms-encryption-key")
        public var encryptionKey: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-algorithm")
        public var encryptionAlgorithm: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-access-tier")
        public var accessTier: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values.AccessTier?
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-ms-if-tags")
        public var ifTags: String?
        @Named("x-ms-tags")
        public var tags: String?
        @Named("x-ms-immutability-policy-until-date")
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-immutability-policy-mode")
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values.ImmutabilityPolicyMode?
        @Named("x-ms-legal-hold")
        public var legalHold: Bool?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-structured-body")
        public var structuredBody: String?
        @Named("x-ms-structured-content-length")
        public var structuredContentLength: Int64?

        public init(
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobContentType: String? = nil,
            blobContentEncoding: String? = nil,
            blobContentLanguage: String? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobCacheControl: String? = nil,
            leaseId: String? = nil,
            blobContentDisposition: String? = nil,
            encryptionKey: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionAlgorithm: String? = nil,
            encryptionScope: String? = nil,
            accessTier: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values.AccessTier? = nil,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            ifNoneMatch: String? = nil,
            ifMatch: String? = nil,
            ifTags: String? = nil,
            tags: String? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values.ImmutabilityPolicyMode? = nil,
            legalHold: Bool? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            structuredBody: String? = nil,
            structuredContentLength: Int64? = nil
        ) {
            self.clientRequestId = clientRequestId
            self.contentMd5 = contentMd5
            self.blobContentType = blobContentType
            self.blobContentEncoding = blobContentEncoding
            self.blobContentLanguage = blobContentLanguage
            self.blobContentMd5 = blobContentMd5
            self.blobCacheControl = blobCacheControl
            self.leaseId = leaseId
            self.blobContentDisposition = blobContentDisposition
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.accessTier = accessTier
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.tags = tags
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.legalHold = legalHold
            self.contentCrc64 = contentCrc64
            self.structuredBody = structuredBody
            self.structuredContentLength = structuredContentLength
            self.blobType = .blockBlob
        }

        private init(
            blobType: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values.XMsBlobType,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes?,
            blobContentType: String?,
            blobContentEncoding: String?,
            blobContentLanguage: String?,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?,
            blobCacheControl: String?,
            leaseId: String?,
            blobContentDisposition: String?,
            encryptionKey: String?,
            encryptionKeySha256: String?,
            encryptionAlgorithm: String?,
            encryptionScope: String?,
            accessTier: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values.AccessTier?,
            ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?,
            ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>?,
            ifNoneMatch: String?,
            ifMatch: String?,
            ifTags: String?,
            tags: String?,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values.ImmutabilityPolicyMode?,
            legalHold: Bool?,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes?,
            structuredBody: String?,
            structuredContentLength: Int64?
        ) {
            self.blobType = blobType
            self.clientRequestId = clientRequestId
            self.contentMd5 = contentMd5
            self.blobContentType = blobContentType
            self.blobContentEncoding = blobContentEncoding
            self.blobContentLanguage = blobContentLanguage
            self.blobContentMd5 = blobContentMd5
            self.blobCacheControl = blobCacheControl
            self.leaseId = leaseId
            self.blobContentDisposition = blobContentDisposition
            self.encryptionKey = encryptionKey
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionAlgorithm = encryptionAlgorithm
            self.encryptionScope = encryptionScope
            self.accessTier = accessTier
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifMatch = ifMatch
            self.ifTags = ifTags
            self.tags = tags
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.legalHold = legalHold
            self.contentCrc64 = contentCrc64
            self.structuredBody = structuredBody
            self.structuredContentLength = structuredContentLength
        }
    }
}

extension MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientRequestId": clientRequestId as Any,
                "contentMd5": contentMd5 as Any,
                "blobContentType": blobContentType as Any,
                "blobContentEncoding": blobContentEncoding as Any,
                "blobContentLanguage": blobContentLanguage as Any,
                "blobContentMd5": blobContentMd5 as Any,
                "blobCacheControl": blobCacheControl as Any,
                "leaseId": leaseId as Any,
                "blobContentDisposition": blobContentDisposition as Any,
                "encryptionKey": encryptionKey.map { _ in "hidden" } as Any,
                "encryptionKeySha256": encryptionKeySha256 as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "encryptionScope": encryptionScope as Any,
                "accessTier": accessTier as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifMatch": ifMatch as Any,
                "ifTags": ifTags as Any,
                "tags": tags as Any,
                "immutabilityPolicyUntilDate": immutabilityPolicyUntilDate as Any,
                "immutabilityPolicyMode": immutabilityPolicyMode as Any,
                "legalHold": legalHold as Any,
                "contentCrc64": contentCrc64 as Any,
                "structuredBody": structuredBody as Any,
                "structuredContentLength": structuredContentLength as Any,
                "metadata": metadata as Any,
            ],
            displayStyle: .struct
        )
    }
}
