public import Byte
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_4648
public import IETF_RFC_9562
public import Microsoft_Azure_Storage_Blob_Contracts_1

extension Microsoft.Azure.Storage.Blob.Path {
    public struct Blob: Sendable {
        package let contract: MicrosoftAzureStorageBlobContracts.API
        package let container: String
        package let blob: String
    }
}

extension Microsoft.Azure.Storage.Blob.Path {
    public func blob(_ container: String, _ blob: String) -> Microsoft.Azure.Storage.Blob.Path.Blob { .init(contract: contract, container: container, blob: blob) }
}

extension Microsoft.Azure.Storage.Blob.Path.Blob {
    public func uploadPagesFromUrl(
        copySource: String,
        sourceRange: String,
        range: String,
        timeout: Int32? = nil,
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
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        sourceIfModifiedSince: String? = nil,
        sourceIfUnmodifiedSince: String? = nil,
        sourceIfMatch: String? = nil,
        sourceIfNoneMatch: String? = nil,
        copySourceAuthorization: String? = nil,
        fileRequestIntent: String? = nil,
        sourceEncryptionKey: String? = nil,
        sourceEncryptionKeySha256: String? = nil,
        sourceEncryptionAlgorithm: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.uploadPagesFromUrl(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders(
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
        )
    }

    public func changeLease(
        leaseId: String,
        proposedLeaseId: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.changeLease(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerBlobHeaders(
                leaseId: leaseId,
                proposedLeaseId: proposedLeaseId,
                clientRequestId: clientRequestId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifMatch: ifMatch,
                ifTags: ifTags
            )
        )
    }

    public func stageBlockFromUrl(
        blockId: IETF.RFC.`4648`.Base64.Bytes,
        copySource: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sourceRange: String? = nil,
        sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
        sourceContentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
        encryptionKey: String? = nil,
        encryptionKeySha256: String? = nil,
        encryptionAlgorithm: String? = nil,
        encryptionScope: String? = nil,
        leaseId: String? = nil,
        sourceIfModifiedSince: String? = nil,
        sourceIfUnmodifiedSince: String? = nil,
        sourceIfMatch: String? = nil,
        sourceIfNoneMatch: String? = nil,
        copySourceAuthorization: String? = nil,
        fileRequestIntent: String? = nil,
        sourceEncryptionKey: String? = nil,
        sourceEncryptionKeySha256: String? = nil,
        sourceEncryptionAlgorithm: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.stageBlockFromUrl(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlQuery(blockId: blockId, timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlHeaders(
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
        )
    }

    public func abortCopyFromUrl(
        copyId: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.abortCopyFromUrl(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.AbortCopyFromUrlQuery(copyId: copyId, timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.AbortCopyFromUrlHeaders(clientRequestId: clientRequestId, leaseId: leaseId)
        )
    }

    public func getAccountInfo(timeout: Int32? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.getAccountInfo(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerBlobHeaders(clientRequestId: clientRequestId)
        )
    }

    public func acquireLease(
        leaseDuration: Int32,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        proposedLeaseId: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.acquireLease(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerBlobHeaders(
                leaseDuration: leaseDuration,
                clientRequestId: clientRequestId,
                proposedLeaseId: proposedLeaseId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifMatch: ifMatch,
                ifTags: ifTags
            )
        )
    }

    public func releaseLease(
        leaseId: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.releaseLease(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerBlobHeaders(
                leaseId: leaseId,
                clientRequestId: clientRequestId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifMatch: ifMatch,
                ifTags: ifTags
            )
        )
    }

    public func renewLease(
        leaseId: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.renewLease(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerBlobHeaders(
                leaseId: leaseId,
                clientRequestId: clientRequestId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifMatch: ifMatch,
                ifTags: ifTags
            )
        )
    }

    public func uploadPages(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders,
        _ request: [Byte]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.uploadPages(container: self.container, blob: self.blob, query, headers, request)
    }

    public func deleteImmutabilityPolicy(
        timeout: Int32? = nil,
        snapshot: String? = nil,
        versionId: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.deleteImmutabilityPolicy(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.DeleteImmutabilityPolicyQuery(timeout: timeout, snapshot: snapshot, versionId: versionId),
            MicrosoftAzureStorageBlobContracts1.Request.DeleteImmutabilityPolicyHeaders(clientRequestId: clientRequestId)
        )
    }

    public func clearPages(
        range: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        encryptionKey: String? = nil,
        encryptionKeySha256: String? = nil,
        encryptionAlgorithm: String? = nil,
        encryptionScope: String? = nil,
        ifSequenceNumberLe: Int64? = nil,
        ifSequenceNumberLt: Int64? = nil,
        ifSequenceNumberEq: Int64? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.clearPages(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.ClearPagesQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.ClearPagesHeaders(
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
        )
    }

    public func getBlockList(
        blockListType: MicrosoftAzureStorageBlobContracts1.Request.GetBlockListQuery.BlockListType,
        snapshot: String? = nil,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.BlockList {
        try await self.contract.getBlockList(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.GetBlockListQuery(blockListType: blockListType, snapshot: snapshot, timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetBlockListHeaders(clientRequestId: clientRequestId, leaseId: leaseId, ifTags: ifTags)
        ).body
    }

    public func appendBlockFromUrl(
        copySource: String,
        timeout: Int32? = nil,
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
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        sourceIfModifiedSince: String? = nil,
        sourceIfUnmodifiedSince: String? = nil,
        sourceIfMatch: String? = nil,
        sourceIfNoneMatch: String? = nil,
        copySourceAuthorization: String? = nil,
        fileRequestIntent: String? = nil,
        sourceEncryptionKey: String? = nil,
        sourceEncryptionKeySha256: String? = nil,
        sourceEncryptionAlgorithm: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.appendBlockFromUrl(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlHeaders(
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
        )
    }

    public func stageBlock(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.StageBlockQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.StageBlockHeaders,
        _ request: [Byte]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.stageBlock(container: self.container, blob: self.blob, query, headers, request)
    }

    public func setExpiry(
        expiryOption: MicrosoftAzureStorageBlobContracts1.Request.SetExpiryHeaders.Values.ExpiryOption,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        expiryTime: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setExpiry(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SetExpiryQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.SetExpiryHeaders(expiryOption: expiryOption, clientRequestId: clientRequestId, expiryTime: expiryTime)
        )
    }

    public func setImmutabilityPolicy(
        immutabilityPolicyUntilDate: String,
        timeout: Int32? = nil,
        snapshot: String? = nil,
        versionId: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifUnmodifiedSince: String? = nil,
        immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyHeaders.Values.ImmutabilityPolicyMode? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setImmutabilityPolicy(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyQuery(timeout: timeout, snapshot: snapshot, versionId: versionId),
            MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyHeaders(
                immutabilityPolicyUntilDate: immutabilityPolicyUntilDate,
                clientRequestId: clientRequestId,
                ifUnmodifiedSince: ifUnmodifiedSince,
                immutabilityPolicyMode: immutabilityPolicyMode
            )
        )
    }

    public func copyIncremental(
        copySource: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.copyIncremental(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.CopyIncrementalQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.CopyIncrementalHeaders(
                copySource: copySource,
                clientRequestId: clientRequestId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifMatch: ifMatch,
                ifTags: ifTags
            )
        )
    }

    public func breakLease(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseBreakPeriod: Int32? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.breakLease(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerBlobHeaders(
                clientRequestId: clientRequestId,
                leaseBreakPeriod: leaseBreakPeriod,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifMatch: ifMatch,
                ifTags: ifTags
            )
        )
    }

    public func setLegalHold(
        legalHold: Bool,
        timeout: Int32? = nil,
        snapshot: String? = nil,
        versionId: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setLegalHold(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SetLegalHoldQuery(timeout: timeout, snapshot: snapshot, versionId: versionId),
            MicrosoftAzureStorageBlobContracts1.Request.SetLegalHoldHeaders(legalHold: legalHold, clientRequestId: clientRequestId)
        )
    }

    public func resize(
        blobContentLength: Int64,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        encryptionKey: String? = nil,
        encryptionKeySha256: String? = nil,
        encryptionAlgorithm: String? = nil,
        encryptionScope: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.resize(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.ResizeQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.ResizeHeaders(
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
        )
    }

    public func setSequenceNumber(
        sequenceNumberAction: MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberHeaders.Values.SequenceNumberAction,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        blobSequenceNumber: Int64? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setSequenceNumber(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberHeaders(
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
        )
    }

    public func setTier(
        accessTier: MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.Values.AccessTier,
        snapshot: String? = nil,
        versionId: String? = nil,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        rehydratePriority: MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.Values.RehydratePriority? = nil,
        leaseId: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setTier(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SetTierQuery(snapshot: snapshot, versionId: versionId, timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders(accessTier: accessTier, clientRequestId: clientRequestId, rehydratePriority: rehydratePriority, leaseId: leaseId, ifTags: ifTags)
        )
    }

    public func getLayout(
        snapshot: String? = nil,
        versionId: String? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        range: String? = nil,
        leaseId: String? = nil,
        ifTags: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifMatch: String? = nil,
        ifNoneMatch: String? = nil,
        encryptionKey: String? = nil,
        encryptionKeySha256: String? = nil,
        encryptionAlgorithm: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.BlobLayout? {
        try await self.contract.getLayout(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.GetLayoutQuery(snapshot: snapshot, versionId: versionId, marker: marker, maxResults: maxResults, timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetLayoutHeaders(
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
        ).body
    }

    public func getPageRanges(
        snapshot: String? = nil,
        timeout: Int32? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        range: String? = nil,
        leaseId: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.PageList {
        try await self.contract.getPageRanges(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesQuery(snapshot: snapshot, timeout: timeout, marker: marker, maxResults: maxResults),
            MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesHeaders(
                clientRequestId: clientRequestId,
                range: range,
                leaseId: leaseId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifMatch: ifMatch,
                ifTags: ifTags
            )
        ).body
    }

    public func appendBlock(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.AppendBlockQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.AppendBlockHeaders,
        _ request: [Byte]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.appendBlock(container: self.container, blob: self.blob, query, headers, request)
    }

    public func commitBlockList(
        timeout: Int32? = nil,
        committed: [IETF.RFC.`4648`.Base64.Bytes]? = nil,
        uncommitted: [IETF.RFC.`4648`.Base64.Bytes]? = nil,
        latest: [IETF.RFC.`4648`.Base64.Bytes]? = nil,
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
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        tags: String? = nil,
        immutabilityPolicyUntilDate: String? = nil,
        immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values.ImmutabilityPolicyMode? = nil,
        legalHold: Bool? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.commitBlockList(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders(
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
                legalHold: legalHold,
                metadata: metadata
            ),
            MicrosoftAzureStorageBlobContracts1.Request.CommitBlockList(committed: committed, uncommitted: uncommitted, latest: latest)
        )
    }

    public func setMetadata(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        encryptionKey: String? = nil,
        encryptionKeySha256: String? = nil,
        encryptionAlgorithm: String? = nil,
        encryptionScope: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setMetadata(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobHeaders(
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
                ifTags: ifTags,
                metadata: metadata
            )
        )
    }

    public func query(
        expression: String,
        snapshot: String? = nil,
        timeout: Int32? = nil,
        inputSerialization: Microsoft.Azure.Storage.Blob.QuerySerialization? = nil,
        outputSerialization: Microsoft.Azure.Storage.Blob.QuerySerialization? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        encryptionKey: String? = nil,
        encryptionKeySha256: String? = nil,
        encryptionAlgorithm: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> [Byte] {
        try await self.contract.query(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.Query2(snapshot: snapshot, timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.QueryHeaders(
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
            ),
            MicrosoftAzureStorageBlobContracts1.Request.Query(expression: expression, inputSerialization: inputSerialization, outputSerialization: outputSerialization)
        ).body
    }

    public func setProperties(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        blobCacheControl: String? = nil,
        blobContentType: String? = nil,
        blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
        blobContentEncoding: String? = nil,
        blobContentLanguage: String? = nil,
        leaseId: String? = nil,
        blobContentDisposition: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setProperties(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesContainerHeaders(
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
        )
    }

    public func seal(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        blobConditionAppendpos: Int64? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.seal(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SealQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.SealHeaders(
                clientRequestId: clientRequestId,
                leaseId: leaseId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifMatch: ifMatch,
                blobConditionAppendpos: blobConditionAppendpos
            )
        )
    }

    public func getPageRangesDiff(
        snapshot: String? = nil,
        timeout: Int32? = nil,
        previousSnapshot: String? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        previousSnapshotUrl: String? = nil,
        range: String? = nil,
        leaseId: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.PageList {
        try await self.contract.getPageRangesDiff(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesDiffQuery(snapshot: snapshot, timeout: timeout, previousSnapshot: previousSnapshot, marker: marker, maxResults: maxResults),
            MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesDiffHeaders(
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
        ).body
    }

    public func createSnapshot(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        encryptionKey: String? = nil,
        encryptionKeySha256: String? = nil,
        encryptionAlgorithm: String? = nil,
        encryptionScope: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        leaseId: String? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.createSnapshot(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotHeaders(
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
                leaseId: leaseId,
                metadata: metadata
            )
        )
    }

    public func setTags(
        tagSet: [Microsoft.Azure.Storage.Blob.BlobTag],
        timeout: Int32? = nil,
        versionId: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
        contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
        ifTags: String? = nil,
        leaseId: String? = nil,
        blobIfModifiedSince: String? = nil,
        blobIfUnmodifiedSince: String? = nil,
        blobIfMatch: String? = nil,
        blobIfNoneMatch: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setTags(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SetTagsQuery(timeout: timeout, versionId: versionId),
            MicrosoftAzureStorageBlobContracts1.Request.SetTagsHeaders(
                clientRequestId: clientRequestId,
                contentMd5: contentMd5,
                contentCrc64: contentCrc64,
                ifTags: ifTags,
                leaseId: leaseId,
                blobIfModifiedSince: blobIfModifiedSince,
                blobIfUnmodifiedSince: blobIfUnmodifiedSince,
                blobIfMatch: blobIfMatch,
                blobIfNoneMatch: blobIfNoneMatch
            ),
            MicrosoftAzureStorageBlobContracts1.Request.SetTags(tagSet: tagSet)
        )
    }

    public func undelete(timeout: Int32? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.undelete(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.UndeleteQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.UndeleteHeaders(clientRequestId: clientRequestId)
        )
    }

    public func getTags(
        timeout: Int32? = nil,
        snapshot: String? = nil,
        versionId: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        ifTags: String? = nil,
        blobIfModifiedSince: String? = nil,
        blobIfUnmodifiedSince: String? = nil,
        blobIfMatch: String? = nil,
        blobIfNoneMatch: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.BlobTags {
        try await self.contract.getTags(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.GetTagsQuery(timeout: timeout, snapshot: snapshot, versionId: versionId),
            MicrosoftAzureStorageBlobContracts1.Request.GetTagsHeaders(
                clientRequestId: clientRequestId,
                leaseId: leaseId,
                ifTags: ifTags,
                blobIfModifiedSince: blobIfModifiedSince,
                blobIfUnmodifiedSince: blobIfUnmodifiedSince,
                blobIfMatch: blobIfMatch,
                blobIfNoneMatch: blobIfNoneMatch
            )
        ).body
    }

    public func download(
        snapshot: String? = nil,
        versionId: String? = nil,
        timeout: Int32? = nil,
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
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> [Byte] {
        try await self.contract.download(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.DownloadQuery(snapshot: snapshot, versionId: versionId, timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.DownloadHeaders(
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
        ).body
    }

    public func copyFromUrl(
        copySource: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        accessTier: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.AccessTier? = nil,
        sourceIfModifiedSince: String? = nil,
        sourceIfUnmodifiedSince: String? = nil,
        sourceIfMatch: String? = nil,
        sourceIfNoneMatch: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        leaseId: String? = nil,
        sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
        tags: String? = nil,
        immutabilityPolicyUntilDate: String? = nil,
        immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.ImmutabilityPolicyMode? = nil,
        legalHold: Bool? = nil,
        copySourceAuthorization: String? = nil,
        encryptionScope: String? = nil,
        copySourceTagOption: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.CopySourceTagOption? = nil,
        fileRequestIntent: String? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.copyFromUrl(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders(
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
                fileRequestIntent: fileRequestIntent,
                metadata: metadata
            )
        )
    }

    public func delete(
        snapshot: String? = nil,
        versionId: String? = nil,
        timeout: Int32? = nil,
        deleteType: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        deleteSnapshots: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobHeaders.Values.DeleteSnapshots? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        accessTierIfModifiedSince: String? = nil,
        accessTierIfUnmodifiedSince: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.delete(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobQuery(snapshot: snapshot, versionId: versionId, timeout: timeout, deleteType: deleteType),
            MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobHeaders(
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
        )
    }

    public func getProperties(
        snapshot: String? = nil,
        versionId: String? = nil,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        encryptionKey: String? = nil,
        encryptionKeySha256: String? = nil,
        encryptionAlgorithm: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.getProperties(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobQuery(snapshot: snapshot, versionId: versionId, timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobHeaders(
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
        )
    }

    public func uploadBlockBlobFromUrl(
        copySource: String,
        timeout: Int32? = nil,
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
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        sourceIfModifiedSince: String? = nil,
        sourceIfUnmodifiedSince: String? = nil,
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
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.uploadBlockBlobFromUrl(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders(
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
                sourceEncryptionAlgorithm: sourceEncryptionAlgorithm,
                metadata: metadata
            )
        )
    }

    public func createPageBlob(
        blobContentLength: Int64,
        timeout: Int32? = nil,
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
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        tags: String? = nil,
        immutabilityPolicyUntilDate: String? = nil,
        immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values.ImmutabilityPolicyMode? = nil,
        legalHold: Bool? = nil,
        accessTier: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values.AccessTier? = nil,
        blobSequenceNumber: Int64? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.createPageBlob(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders(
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
                blobSequenceNumber: blobSequenceNumber,
                metadata: metadata
            )
        )
    }

    public func startCopyFromUrl(
        copySource: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        accessTier: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.AccessTier? = nil,
        rehydratePriority: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.RehydratePriority? = nil,
        sourceIfModifiedSince: String? = nil,
        sourceIfUnmodifiedSince: String? = nil,
        sourceIfMatch: String? = nil,
        sourceIfNoneMatch: String? = nil,
        sourceIfTags: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        leaseId: String? = nil,
        tags: String? = nil,
        sealBlob: Bool? = nil,
        immutabilityPolicyUntilDate: String? = nil,
        immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.ImmutabilityPolicyMode? = nil,
        legalHold: Bool? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.startCopyFromUrl(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders(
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
                legalHold: legalHold,
                metadata: metadata
            )
        )
    }

    public func createAppendBlob(
        timeout: Int32? = nil,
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
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        tags: String? = nil,
        immutabilityPolicyUntilDate: String? = nil,
        immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders.Values.ImmutabilityPolicyMode? = nil,
        legalHold: Bool? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.createAppendBlob(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders(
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
                metadata: metadata
            )
        )
    }

    public func uploadBlockBlob(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders,
        _ request: [Byte]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.uploadBlockBlob(container: self.container, blob: self.blob, query, headers, request)
    }

    public func uploadPagesFromUrlReply(
        copySource: String,
        sourceRange: String,
        range: String,
        timeout: Int32? = nil,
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
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        sourceIfModifiedSince: String? = nil,
        sourceIfUnmodifiedSince: String? = nil,
        sourceIfMatch: String? = nil,
        sourceIfNoneMatch: String? = nil,
        copySourceAuthorization: String? = nil,
        fileRequestIntent: String? = nil,
        sourceEncryptionKey: String? = nil,
        sourceEncryptionKeySha256: String? = nil,
        sourceEncryptionAlgorithm: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.UploadPagesFromUrlHeaders, HTTP.Reply.Nothing> {
        try await self.contract.uploadPagesFromUrl(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders(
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
        )
    }

    public func changeLeaseReply(
        leaseId: String,
        proposedLeaseId: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ChangeLeaseContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.changeLease(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerBlobHeaders(
                leaseId: leaseId,
                proposedLeaseId: proposedLeaseId,
                clientRequestId: clientRequestId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifMatch: ifMatch,
                ifTags: ifTags
            )
        )
    }

    public func stageBlockFromUrlReply(
        blockId: IETF.RFC.`4648`.Base64.Bytes,
        copySource: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sourceRange: String? = nil,
        sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
        sourceContentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
        encryptionKey: String? = nil,
        encryptionKeySha256: String? = nil,
        encryptionAlgorithm: String? = nil,
        encryptionScope: String? = nil,
        leaseId: String? = nil,
        sourceIfModifiedSince: String? = nil,
        sourceIfUnmodifiedSince: String? = nil,
        sourceIfMatch: String? = nil,
        sourceIfNoneMatch: String? = nil,
        copySourceAuthorization: String? = nil,
        fileRequestIntent: String? = nil,
        sourceEncryptionKey: String? = nil,
        sourceEncryptionKeySha256: String? = nil,
        sourceEncryptionAlgorithm: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.StageBlockFromUrlHeaders, HTTP.Reply.Nothing> {
        try await self.contract.stageBlockFromUrl(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlQuery(blockId: blockId, timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlHeaders(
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
        )
    }

    public func abortCopyFromUrlReply(
        copyId: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.AbortCopyFromUrlHeaders, HTTP.Reply.Nothing> {
        try await self.contract.abortCopyFromUrl(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.AbortCopyFromUrlQuery(copyId: copyId, timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.AbortCopyFromUrlHeaders(clientRequestId: clientRequestId, leaseId: leaseId)
        )
    }

    public func getAccountInfoReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.getAccountInfo(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerBlobHeaders(clientRequestId: clientRequestId)
        )
    }

    public func acquireLeaseReply(
        leaseDuration: Int32,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        proposedLeaseId: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.AcquireLeaseContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.acquireLease(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerBlobHeaders(
                leaseDuration: leaseDuration,
                clientRequestId: clientRequestId,
                proposedLeaseId: proposedLeaseId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifMatch: ifMatch,
                ifTags: ifTags
            )
        )
    }

    public func releaseLeaseReply(
        leaseId: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ReleaseLeaseContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.releaseLease(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerBlobHeaders(
                leaseId: leaseId,
                clientRequestId: clientRequestId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifMatch: ifMatch,
                ifTags: ifTags
            )
        )
    }

    public func renewLeaseReply(
        leaseId: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.RenewLeaseContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.renewLease(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerBlobHeaders(
                leaseId: leaseId,
                clientRequestId: clientRequestId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifMatch: ifMatch,
                ifTags: ifTags
            )
        )
    }

    public func uploadPagesReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders,
        _ request: [Byte]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.UploadPagesHeaders, HTTP.Reply.Nothing> {
        try await self.contract.uploadPages(container: self.container, blob: self.blob, query, headers, request)
    }

    public func deleteImmutabilityPolicyReply(
        timeout: Int32? = nil,
        snapshot: String? = nil,
        versionId: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.DeleteImmutabilityPolicyHeaders, HTTP.Reply.Nothing> {
        try await self.contract.deleteImmutabilityPolicy(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.DeleteImmutabilityPolicyQuery(timeout: timeout, snapshot: snapshot, versionId: versionId),
            MicrosoftAzureStorageBlobContracts1.Request.DeleteImmutabilityPolicyHeaders(clientRequestId: clientRequestId)
        )
    }

    public func clearPagesReply(
        range: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        encryptionKey: String? = nil,
        encryptionKeySha256: String? = nil,
        encryptionAlgorithm: String? = nil,
        encryptionScope: String? = nil,
        ifSequenceNumberLe: Int64? = nil,
        ifSequenceNumberLt: Int64? = nil,
        ifSequenceNumberEq: Int64? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ClearPagesHeaders, HTTP.Reply.Nothing> {
        try await self.contract.clearPages(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.ClearPagesQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.ClearPagesHeaders(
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
        )
    }

    public func getBlockListReply(
        blockListType: MicrosoftAzureStorageBlobContracts1.Request.GetBlockListQuery.BlockListType,
        snapshot: String? = nil,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetBlockListHeaders, Microsoft.Azure.Storage.Blob.BlockList> {
        try await self.contract.getBlockList(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.GetBlockListQuery(blockListType: blockListType, snapshot: snapshot, timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetBlockListHeaders(clientRequestId: clientRequestId, leaseId: leaseId, ifTags: ifTags)
        )
    }

    public func appendBlockFromUrlReply(
        copySource: String,
        timeout: Int32? = nil,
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
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        sourceIfModifiedSince: String? = nil,
        sourceIfUnmodifiedSince: String? = nil,
        sourceIfMatch: String? = nil,
        sourceIfNoneMatch: String? = nil,
        copySourceAuthorization: String? = nil,
        fileRequestIntent: String? = nil,
        sourceEncryptionKey: String? = nil,
        sourceEncryptionKeySha256: String? = nil,
        sourceEncryptionAlgorithm: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.AppendBlockFromUrlHeaders, HTTP.Reply.Nothing> {
        try await self.contract.appendBlockFromUrl(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlHeaders(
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
        )
    }

    public func stageBlockReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.StageBlockQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.StageBlockHeaders,
        _ request: [Byte]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.StageBlockHeaders, HTTP.Reply.Nothing> {
        try await self.contract.stageBlock(container: self.container, blob: self.blob, query, headers, request)
    }

    public func setExpiryReply(
        expiryOption: MicrosoftAzureStorageBlobContracts1.Request.SetExpiryHeaders.Values.ExpiryOption,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        expiryTime: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetExpiryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setExpiry(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SetExpiryQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.SetExpiryHeaders(expiryOption: expiryOption, clientRequestId: clientRequestId, expiryTime: expiryTime)
        )
    }

    public func setImmutabilityPolicyReply(
        immutabilityPolicyUntilDate: String,
        timeout: Int32? = nil,
        snapshot: String? = nil,
        versionId: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifUnmodifiedSince: String? = nil,
        immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyHeaders.Values.ImmutabilityPolicyMode? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetImmutabilityPolicyHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setImmutabilityPolicy(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyQuery(timeout: timeout, snapshot: snapshot, versionId: versionId),
            MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyHeaders(
                immutabilityPolicyUntilDate: immutabilityPolicyUntilDate,
                clientRequestId: clientRequestId,
                ifUnmodifiedSince: ifUnmodifiedSince,
                immutabilityPolicyMode: immutabilityPolicyMode
            )
        )
    }

    public func copyIncrementalReply(
        copySource: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CopyIncrementalHeaders, HTTP.Reply.Nothing> {
        try await self.contract.copyIncremental(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.CopyIncrementalQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.CopyIncrementalHeaders(
                copySource: copySource,
                clientRequestId: clientRequestId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifMatch: ifMatch,
                ifTags: ifTags
            )
        )
    }

    public func breakLeaseReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseBreakPeriod: Int32? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.BreakLeaseContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.breakLease(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerBlobHeaders(
                clientRequestId: clientRequestId,
                leaseBreakPeriod: leaseBreakPeriod,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifMatch: ifMatch,
                ifTags: ifTags
            )
        )
    }

    public func setLegalHoldReply(
        legalHold: Bool,
        timeout: Int32? = nil,
        snapshot: String? = nil,
        versionId: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetLegalHoldHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setLegalHold(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SetLegalHoldQuery(timeout: timeout, snapshot: snapshot, versionId: versionId),
            MicrosoftAzureStorageBlobContracts1.Request.SetLegalHoldHeaders(legalHold: legalHold, clientRequestId: clientRequestId)
        )
    }

    public func resizeReply(
        blobContentLength: Int64,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        encryptionKey: String? = nil,
        encryptionKeySha256: String? = nil,
        encryptionAlgorithm: String? = nil,
        encryptionScope: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ResizeHeaders, HTTP.Reply.Nothing> {
        try await self.contract.resize(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.ResizeQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.ResizeHeaders(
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
        )
    }

    public func setSequenceNumberReply(
        sequenceNumberAction: MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberHeaders.Values.SequenceNumberAction,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        blobSequenceNumber: Int64? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetSequenceNumberHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setSequenceNumber(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberHeaders(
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
        )
    }

    public func setTierReply(
        accessTier: MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.Values.AccessTier,
        snapshot: String? = nil,
        versionId: String? = nil,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        rehydratePriority: MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.Values.RehydratePriority? = nil,
        leaseId: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetTierHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setTier(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SetTierQuery(snapshot: snapshot, versionId: versionId, timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders(accessTier: accessTier, clientRequestId: clientRequestId, rehydratePriority: rehydratePriority, leaseId: leaseId, ifTags: ifTags)
        )
    }

    public func getLayoutReply(
        snapshot: String? = nil,
        versionId: String? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        range: String? = nil,
        leaseId: String? = nil,
        ifTags: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifMatch: String? = nil,
        ifNoneMatch: String? = nil,
        encryptionKey: String? = nil,
        encryptionKeySha256: String? = nil,
        encryptionAlgorithm: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders, Microsoft.Azure.Storage.Blob.BlobLayout?> {
        try await self.contract.getLayout(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.GetLayoutQuery(snapshot: snapshot, versionId: versionId, marker: marker, maxResults: maxResults, timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetLayoutHeaders(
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
        )
    }

    public func getPageRangesReply(
        snapshot: String? = nil,
        timeout: Int32? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        range: String? = nil,
        leaseId: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetPageRangesHeaders, Microsoft.Azure.Storage.Blob.PageList> {
        try await self.contract.getPageRanges(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesQuery(snapshot: snapshot, timeout: timeout, marker: marker, maxResults: maxResults),
            MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesHeaders(
                clientRequestId: clientRequestId,
                range: range,
                leaseId: leaseId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifMatch: ifMatch,
                ifTags: ifTags
            )
        )
    }

    public func appendBlockReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.AppendBlockQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.AppendBlockHeaders,
        _ request: [Byte]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.AppendBlockHeaders, HTTP.Reply.Nothing> {
        try await self.contract.appendBlock(container: self.container, blob: self.blob, query, headers, request)
    }

    public func commitBlockListReply(
        timeout: Int32? = nil,
        committed: [IETF.RFC.`4648`.Base64.Bytes]? = nil,
        uncommitted: [IETF.RFC.`4648`.Base64.Bytes]? = nil,
        latest: [IETF.RFC.`4648`.Base64.Bytes]? = nil,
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
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        tags: String? = nil,
        immutabilityPolicyUntilDate: String? = nil,
        immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values.ImmutabilityPolicyMode? = nil,
        legalHold: Bool? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CommitBlockListHeaders, HTTP.Reply.Nothing> {
        try await self.contract.commitBlockList(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders(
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
                legalHold: legalHold,
                metadata: metadata
            ),
            MicrosoftAzureStorageBlobContracts1.Request.CommitBlockList(committed: committed, uncommitted: uncommitted, latest: latest)
        )
    }

    public func setMetadataReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        encryptionKey: String? = nil,
        encryptionKeySha256: String? = nil,
        encryptionAlgorithm: String? = nil,
        encryptionScope: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetMetadataContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setMetadata(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobHeaders(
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
                ifTags: ifTags,
                metadata: metadata
            )
        )
    }

    public func queryReply(
        expression: String,
        snapshot: String? = nil,
        timeout: Int32? = nil,
        inputSerialization: Microsoft.Azure.Storage.Blob.QuerySerialization? = nil,
        outputSerialization: Microsoft.Azure.Storage.Blob.QuerySerialization? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        encryptionKey: String? = nil,
        encryptionKeySha256: String? = nil,
        encryptionAlgorithm: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders, [Byte]> {
        try await self.contract.query(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.Query2(snapshot: snapshot, timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.QueryHeaders(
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
            ),
            MicrosoftAzureStorageBlobContracts1.Request.Query(expression: expression, inputSerialization: inputSerialization, outputSerialization: outputSerialization)
        )
    }

    public func setPropertiesReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        blobCacheControl: String? = nil,
        blobContentType: String? = nil,
        blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
        blobContentEncoding: String? = nil,
        blobContentLanguage: String? = nil,
        leaseId: String? = nil,
        blobContentDisposition: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetPropertiesContainerHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setProperties(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesContainerHeaders(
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
        )
    }

    public func sealReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        blobConditionAppendpos: Int64? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SealHeaders, HTTP.Reply.Nothing> {
        try await self.contract.seal(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SealQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.SealHeaders(
                clientRequestId: clientRequestId,
                leaseId: leaseId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifMatch: ifMatch,
                blobConditionAppendpos: blobConditionAppendpos
            )
        )
    }

    public func getPageRangesDiffReply(
        snapshot: String? = nil,
        timeout: Int32? = nil,
        previousSnapshot: String? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        previousSnapshotUrl: String? = nil,
        range: String? = nil,
        leaseId: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetPageRangesDiffHeaders, Microsoft.Azure.Storage.Blob.PageList> {
        try await self.contract.getPageRangesDiff(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesDiffQuery(snapshot: snapshot, timeout: timeout, previousSnapshot: previousSnapshot, marker: marker, maxResults: maxResults),
            MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesDiffHeaders(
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
        )
    }

    public func createSnapshotReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        encryptionKey: String? = nil,
        encryptionKeySha256: String? = nil,
        encryptionAlgorithm: String? = nil,
        encryptionScope: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        leaseId: String? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CreateSnapshotHeaders, HTTP.Reply.Nothing> {
        try await self.contract.createSnapshot(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotHeaders(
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
                leaseId: leaseId,
                metadata: metadata
            )
        )
    }

    public func setTagsReply(
        tagSet: [Microsoft.Azure.Storage.Blob.BlobTag],
        timeout: Int32? = nil,
        versionId: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
        contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
        ifTags: String? = nil,
        leaseId: String? = nil,
        blobIfModifiedSince: String? = nil,
        blobIfUnmodifiedSince: String? = nil,
        blobIfMatch: String? = nil,
        blobIfNoneMatch: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetTagsHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setTags(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.SetTagsQuery(timeout: timeout, versionId: versionId),
            MicrosoftAzureStorageBlobContracts1.Request.SetTagsHeaders(
                clientRequestId: clientRequestId,
                contentMd5: contentMd5,
                contentCrc64: contentCrc64,
                ifTags: ifTags,
                leaseId: leaseId,
                blobIfModifiedSince: blobIfModifiedSince,
                blobIfUnmodifiedSince: blobIfUnmodifiedSince,
                blobIfMatch: blobIfMatch,
                blobIfNoneMatch: blobIfNoneMatch
            ),
            MicrosoftAzureStorageBlobContracts1.Request.SetTags(tagSet: tagSet)
        )
    }

    public func undeleteReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.UndeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.undelete(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.UndeleteQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.UndeleteHeaders(clientRequestId: clientRequestId)
        )
    }

    public func getTagsReply(
        timeout: Int32? = nil,
        snapshot: String? = nil,
        versionId: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        ifTags: String? = nil,
        blobIfModifiedSince: String? = nil,
        blobIfUnmodifiedSince: String? = nil,
        blobIfMatch: String? = nil,
        blobIfNoneMatch: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetTagsHeaders, Microsoft.Azure.Storage.Blob.BlobTags> {
        try await self.contract.getTags(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.GetTagsQuery(timeout: timeout, snapshot: snapshot, versionId: versionId),
            MicrosoftAzureStorageBlobContracts1.Request.GetTagsHeaders(
                clientRequestId: clientRequestId,
                leaseId: leaseId,
                ifTags: ifTags,
                blobIfModifiedSince: blobIfModifiedSince,
                blobIfUnmodifiedSince: blobIfUnmodifiedSince,
                blobIfMatch: blobIfMatch,
                blobIfNoneMatch: blobIfNoneMatch
            )
        )
    }

    public func downloadReply(
        snapshot: String? = nil,
        versionId: String? = nil,
        timeout: Int32? = nil,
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
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders, [Byte]> {
        try await self.contract.download(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.DownloadQuery(snapshot: snapshot, versionId: versionId, timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.DownloadHeaders(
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
        )
    }

    public func copyFromUrlReply(
        copySource: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        accessTier: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.AccessTier? = nil,
        sourceIfModifiedSince: String? = nil,
        sourceIfUnmodifiedSince: String? = nil,
        sourceIfMatch: String? = nil,
        sourceIfNoneMatch: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        leaseId: String? = nil,
        sourceContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
        tags: String? = nil,
        immutabilityPolicyUntilDate: String? = nil,
        immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.ImmutabilityPolicyMode? = nil,
        legalHold: Bool? = nil,
        copySourceAuthorization: String? = nil,
        encryptionScope: String? = nil,
        copySourceTagOption: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.CopySourceTagOption? = nil,
        fileRequestIntent: String? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CopyFromUrlHeaders, HTTP.Reply.Nothing> {
        try await self.contract.copyFromUrl(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders(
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
                fileRequestIntent: fileRequestIntent,
                metadata: metadata
            )
        )
    }

    public func deleteReply(
        snapshot: String? = nil,
        versionId: String? = nil,
        timeout: Int32? = nil,
        deleteType: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        deleteSnapshots: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobHeaders.Values.DeleteSnapshots? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        accessTierIfModifiedSince: String? = nil,
        accessTierIfUnmodifiedSince: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.DeleteContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.delete(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobQuery(snapshot: snapshot, versionId: versionId, timeout: timeout, deleteType: deleteType),
            MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobHeaders(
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
        )
    }

    public func getPropertiesReply(
        snapshot: String? = nil,
        versionId: String? = nil,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        encryptionKey: String? = nil,
        encryptionKeySha256: String? = nil,
        encryptionAlgorithm: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.getProperties(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobQuery(snapshot: snapshot, versionId: versionId, timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobHeaders(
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
        )
    }

    public func uploadBlockBlobFromUrlReply(
        copySource: String,
        timeout: Int32? = nil,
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
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        sourceIfModifiedSince: String? = nil,
        sourceIfUnmodifiedSince: String? = nil,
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
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.UploadBlockBlobFromUrlHeaders, HTTP.Reply.Nothing> {
        try await self.contract.uploadBlockBlobFromUrl(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders(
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
                sourceEncryptionAlgorithm: sourceEncryptionAlgorithm,
                metadata: metadata
            )
        )
    }

    public func createPageBlobReply(
        blobContentLength: Int64,
        timeout: Int32? = nil,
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
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        tags: String? = nil,
        immutabilityPolicyUntilDate: String? = nil,
        immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values.ImmutabilityPolicyMode? = nil,
        legalHold: Bool? = nil,
        accessTier: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values.AccessTier? = nil,
        blobSequenceNumber: Int64? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CreatePageBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.createPageBlob(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders(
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
                blobSequenceNumber: blobSequenceNumber,
                metadata: metadata
            )
        )
    }

    public func startCopyFromUrlReply(
        copySource: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        accessTier: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.AccessTier? = nil,
        rehydratePriority: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.RehydratePriority? = nil,
        sourceIfModifiedSince: String? = nil,
        sourceIfUnmodifiedSince: String? = nil,
        sourceIfMatch: String? = nil,
        sourceIfNoneMatch: String? = nil,
        sourceIfTags: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        leaseId: String? = nil,
        tags: String? = nil,
        sealBlob: Bool? = nil,
        immutabilityPolicyUntilDate: String? = nil,
        immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.Values.ImmutabilityPolicyMode? = nil,
        legalHold: Bool? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.StartCopyFromUrlHeaders, HTTP.Reply.Nothing> {
        try await self.contract.startCopyFromUrl(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders(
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
                legalHold: legalHold,
                metadata: metadata
            )
        )
    }

    public func createAppendBlobReply(
        timeout: Int32? = nil,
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
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifMatch: String? = nil,
        ifTags: String? = nil,
        tags: String? = nil,
        immutabilityPolicyUntilDate: String? = nil,
        immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders.Values.ImmutabilityPolicyMode? = nil,
        legalHold: Bool? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CreateAppendBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.createAppendBlob(
            container: self.container,
            blob: self.blob,
            MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders(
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
                metadata: metadata
            )
        )
    }

    public func uploadBlockBlobReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders,
        _ request: [Byte]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.UploadBlockBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.uploadBlockBlob(container: self.container, blob: self.blob, query, headers, request)
    }
}
