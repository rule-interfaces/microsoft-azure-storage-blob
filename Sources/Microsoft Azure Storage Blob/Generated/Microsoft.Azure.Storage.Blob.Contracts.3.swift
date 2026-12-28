public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_Storage_Blob_Contracts_1
public import Microsoft_Azure_Storage_Blob_Types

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
        _ query: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.uploadPagesFromUrl(container: self.container, blob: self.blob, query, headers)
    }

    public func changeLease(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.changeLease(container: self.container, blob: self.blob, query, headers)
    }

    public func stageBlockFromUrl(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.stageBlockFromUrl(container: self.container, blob: self.blob, query, headers)
    }

    public func abortCopyFromUrl(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.AbortCopyFromUrlQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.AbortCopyFromUrlHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.abortCopyFromUrl(container: self.container, blob: self.blob, query, headers)
    }

    public func getAccountInfo(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.getAccountInfo(container: self.container, blob: self.blob, query, headers)
    }

    public func acquireLease(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.acquireLease(container: self.container, blob: self.blob, query, headers)
    }

    public func releaseLease(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.releaseLease(container: self.container, blob: self.blob, query, headers)
    }

    public func renewLease(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.renewLease(container: self.container, blob: self.blob, query, headers)
    }

    public func uploadPages(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders,
        _ request: [Byte]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.uploadPages(container: self.container, blob: self.blob, query, headers, request)
    }

    public func deleteImmutabilityPolicy(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.DeleteImmutabilityPolicyQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.DeleteImmutabilityPolicyHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.deleteImmutabilityPolicy(container: self.container, blob: self.blob, query, headers)
    }

    public func clearPages(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ClearPagesQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ClearPagesHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.clearPages(container: self.container, blob: self.blob, query, headers)
    }

    public func getBlockList(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetBlockListQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetBlockListHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.BlockList {
        try await self.contract.getBlockList(container: self.container, blob: self.blob, query, headers).body
    }

    public func appendBlockFromUrl(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.appendBlockFromUrl(container: self.container, blob: self.blob, query, headers)
    }

    public func stageBlock(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.StageBlockQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.StageBlockHeaders,
        _ request: [Byte]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.stageBlock(container: self.container, blob: self.blob, query, headers, request)
    }

    public func setExpiry(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetExpiryQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetExpiryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setExpiry(container: self.container, blob: self.blob, query, headers)
    }

    public func setImmutabilityPolicy(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setImmutabilityPolicy(container: self.container, blob: self.blob, query, headers)
    }

    public func copyIncremental(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.CopyIncrementalQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.CopyIncrementalHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.copyIncremental(container: self.container, blob: self.blob, query, headers)
    }

    public func breakLease(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.breakLease(container: self.container, blob: self.blob, query, headers)
    }

    public func setLegalHold(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetLegalHoldQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetLegalHoldHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setLegalHold(container: self.container, blob: self.blob, query, headers)
    }

    public func resize(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ResizeQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ResizeHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.resize(container: self.container, blob: self.blob, query, headers)
    }

    public func setSequenceNumber(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setSequenceNumber(container: self.container, blob: self.blob, query, headers)
    }

    public func setTier(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetTierQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setTier(container: self.container, blob: self.blob, query, headers)
    }

    public func getLayout(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetLayoutQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetLayoutHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.BlobLayout? {
        try await self.contract.getLayout(container: self.container, blob: self.blob, query, headers).body
    }

    public func getPageRanges(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.PageList {
        try await self.contract.getPageRanges(container: self.container, blob: self.blob, query, headers).body
    }

    public func appendBlock(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.AppendBlockQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.AppendBlockHeaders,
        _ request: [Byte]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.appendBlock(container: self.container, blob: self.blob, query, headers, request)
    }

    public func commitBlockList(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders,
        _ request: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockList
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.commitBlockList(container: self.container, blob: self.blob, query, headers, request)
    }

    public func setMetadata(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setMetadata(container: self.container, blob: self.blob, query, headers)
    }

    public func query(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.Query2,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.QueryHeaders,
        _ request: MicrosoftAzureStorageBlobContracts1.Request.Query
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> [Byte] {
        try await self.contract.query(container: self.container, blob: self.blob, query, headers, request).body
    }

    public func setProperties(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesContainerHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setProperties(container: self.container, blob: self.blob, query, headers)
    }

    public func seal(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SealQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SealHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.seal(container: self.container, blob: self.blob, query, headers)
    }

    public func getPageRangesDiff(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesDiffQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesDiffHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.PageList {
        try await self.contract.getPageRangesDiff(container: self.container, blob: self.blob, query, headers).body
    }

    public func createSnapshot(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.createSnapshot(container: self.container, blob: self.blob, query, headers)
    }

    public func setTags(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetTagsQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetTagsHeaders,
        _ request: MicrosoftAzureStorageBlobContracts1.Request.SetTags
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setTags(container: self.container, blob: self.blob, query, headers, request)
    }

    public func undelete(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.UndeleteQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.UndeleteHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.undelete(container: self.container, blob: self.blob, query, headers)
    }

    public func getTags(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetTagsQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetTagsHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.BlobTags {
        try await self.contract.getTags(container: self.container, blob: self.blob, query, headers).body
    }

    public func download(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.DownloadQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.DownloadHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> [Byte] {
        try await self.contract.download(container: self.container, blob: self.blob, query, headers).body
    }

    public func copyFromUrl(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.copyFromUrl(container: self.container, blob: self.blob, query, headers)
    }

    public func delete(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.delete(container: self.container, blob: self.blob, query, headers)
    }

    public func getProperties(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.getProperties(container: self.container, blob: self.blob, query, headers)
    }

    public func uploadBlockBlobFromUrl(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.uploadBlockBlobFromUrl(container: self.container, blob: self.blob, query, headers)
    }

    public func createPageBlob(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.createPageBlob(container: self.container, blob: self.blob, query, headers)
    }

    public func startCopyFromUrl(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.startCopyFromUrl(container: self.container, blob: self.blob, query, headers)
    }

    public func createAppendBlob(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.createAppendBlob(container: self.container, blob: self.blob, query, headers)
    }

    public func uploadBlockBlob(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders,
        _ request: [Byte]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.uploadBlockBlob(container: self.container, blob: self.blob, query, headers, request)
    }

    public func uploadPagesFromUrlReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.UploadPagesFromUrlHeaders, HTTP.Reply.Nothing> {
        try await self.contract.uploadPagesFromUrl(container: self.container, blob: self.blob, query, headers)
    }

    public func changeLeaseReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ChangeLeaseContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.changeLease(container: self.container, blob: self.blob, query, headers)
    }

    public func stageBlockFromUrlReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.StageBlockFromUrlHeaders, HTTP.Reply.Nothing> {
        try await self.contract.stageBlockFromUrl(container: self.container, blob: self.blob, query, headers)
    }

    public func abortCopyFromUrlReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.AbortCopyFromUrlQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.AbortCopyFromUrlHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.AbortCopyFromUrlHeaders, HTTP.Reply.Nothing> {
        try await self.contract.abortCopyFromUrl(container: self.container, blob: self.blob, query, headers)
    }

    public func getAccountInfoReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.getAccountInfo(container: self.container, blob: self.blob, query, headers)
    }

    public func acquireLeaseReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.AcquireLeaseContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.acquireLease(container: self.container, blob: self.blob, query, headers)
    }

    public func releaseLeaseReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ReleaseLeaseContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.releaseLease(container: self.container, blob: self.blob, query, headers)
    }

    public func renewLeaseReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.RenewLeaseContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.renewLease(container: self.container, blob: self.blob, query, headers)
    }

    public func uploadPagesReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders,
        _ request: [Byte]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.UploadPagesHeaders, HTTP.Reply.Nothing> {
        try await self.contract.uploadPages(container: self.container, blob: self.blob, query, headers, request)
    }

    public func deleteImmutabilityPolicyReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.DeleteImmutabilityPolicyQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.DeleteImmutabilityPolicyHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.DeleteImmutabilityPolicyHeaders, HTTP.Reply.Nothing> {
        try await self.contract.deleteImmutabilityPolicy(container: self.container, blob: self.blob, query, headers)
    }

    public func clearPagesReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ClearPagesQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ClearPagesHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ClearPagesHeaders, HTTP.Reply.Nothing> {
        try await self.contract.clearPages(container: self.container, blob: self.blob, query, headers)
    }

    public func getBlockListReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetBlockListQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetBlockListHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetBlockListHeaders, Microsoft.Azure.Storage.Blob.BlockList> {
        try await self.contract.getBlockList(container: self.container, blob: self.blob, query, headers)
    }

    public func appendBlockFromUrlReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.AppendBlockFromUrlHeaders, HTTP.Reply.Nothing> {
        try await self.contract.appendBlockFromUrl(container: self.container, blob: self.blob, query, headers)
    }

    public func stageBlockReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.StageBlockQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.StageBlockHeaders,
        _ request: [Byte]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.StageBlockHeaders, HTTP.Reply.Nothing> {
        try await self.contract.stageBlock(container: self.container, blob: self.blob, query, headers, request)
    }

    public func setExpiryReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetExpiryQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetExpiryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetExpiryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setExpiry(container: self.container, blob: self.blob, query, headers)
    }

    public func setImmutabilityPolicyReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetImmutabilityPolicyHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setImmutabilityPolicy(container: self.container, blob: self.blob, query, headers)
    }

    public func copyIncrementalReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.CopyIncrementalQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.CopyIncrementalHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CopyIncrementalHeaders, HTTP.Reply.Nothing> {
        try await self.contract.copyIncremental(container: self.container, blob: self.blob, query, headers)
    }

    public func breakLeaseReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.BreakLeaseContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.breakLease(container: self.container, blob: self.blob, query, headers)
    }

    public func setLegalHoldReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetLegalHoldQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetLegalHoldHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetLegalHoldHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setLegalHold(container: self.container, blob: self.blob, query, headers)
    }

    public func resizeReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ResizeQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ResizeHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ResizeHeaders, HTTP.Reply.Nothing> {
        try await self.contract.resize(container: self.container, blob: self.blob, query, headers)
    }

    public func setSequenceNumberReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetSequenceNumberHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setSequenceNumber(container: self.container, blob: self.blob, query, headers)
    }

    public func setTierReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetTierQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetTierHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setTier(container: self.container, blob: self.blob, query, headers)
    }

    public func getLayoutReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetLayoutQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetLayoutHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders, Microsoft.Azure.Storage.Blob.BlobLayout?> {
        try await self.contract.getLayout(container: self.container, blob: self.blob, query, headers)
    }

    public func getPageRangesReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetPageRangesHeaders, Microsoft.Azure.Storage.Blob.PageList> {
        try await self.contract.getPageRanges(container: self.container, blob: self.blob, query, headers)
    }

    public func appendBlockReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.AppendBlockQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.AppendBlockHeaders,
        _ request: [Byte]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.AppendBlockHeaders, HTTP.Reply.Nothing> {
        try await self.contract.appendBlock(container: self.container, blob: self.blob, query, headers, request)
    }

    public func commitBlockListReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders,
        _ request: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockList
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CommitBlockListHeaders, HTTP.Reply.Nothing> {
        try await self.contract.commitBlockList(container: self.container, blob: self.blob, query, headers, request)
    }

    public func setMetadataReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetMetadataContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setMetadata(container: self.container, blob: self.blob, query, headers)
    }

    public func queryReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.Query2,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.QueryHeaders,
        _ request: MicrosoftAzureStorageBlobContracts1.Request.Query
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders, [Byte]> {
        try await self.contract.query(container: self.container, blob: self.blob, query, headers, request)
    }

    public func setPropertiesReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesContainerHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetPropertiesContainerHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setProperties(container: self.container, blob: self.blob, query, headers)
    }

    public func sealReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SealQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SealHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SealHeaders, HTTP.Reply.Nothing> {
        try await self.contract.seal(container: self.container, blob: self.blob, query, headers)
    }

    public func getPageRangesDiffReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesDiffQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesDiffHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetPageRangesDiffHeaders, Microsoft.Azure.Storage.Blob.PageList> {
        try await self.contract.getPageRangesDiff(container: self.container, blob: self.blob, query, headers)
    }

    public func createSnapshotReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CreateSnapshotHeaders, HTTP.Reply.Nothing> {
        try await self.contract.createSnapshot(container: self.container, blob: self.blob, query, headers)
    }

    public func setTagsReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetTagsQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetTagsHeaders,
        _ request: MicrosoftAzureStorageBlobContracts1.Request.SetTags
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetTagsHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setTags(container: self.container, blob: self.blob, query, headers, request)
    }

    public func undeleteReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.UndeleteQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.UndeleteHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.UndeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.undelete(container: self.container, blob: self.blob, query, headers)
    }

    public func getTagsReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetTagsQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetTagsHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetTagsHeaders, Microsoft.Azure.Storage.Blob.BlobTags> {
        try await self.contract.getTags(container: self.container, blob: self.blob, query, headers)
    }

    public func downloadReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.DownloadQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.DownloadHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders, [Byte]> {
        try await self.contract.download(container: self.container, blob: self.blob, query, headers)
    }

    public func copyFromUrlReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CopyFromUrlHeaders, HTTP.Reply.Nothing> {
        try await self.contract.copyFromUrl(container: self.container, blob: self.blob, query, headers)
    }

    public func deleteReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.DeleteContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.delete(container: self.container, blob: self.blob, query, headers)
    }

    public func getPropertiesReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.getProperties(container: self.container, blob: self.blob, query, headers)
    }

    public func uploadBlockBlobFromUrlReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.UploadBlockBlobFromUrlHeaders, HTTP.Reply.Nothing> {
        try await self.contract.uploadBlockBlobFromUrl(container: self.container, blob: self.blob, query, headers)
    }

    public func createPageBlobReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CreatePageBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.createPageBlob(container: self.container, blob: self.blob, query, headers)
    }

    public func startCopyFromUrlReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.StartCopyFromUrlHeaders, HTTP.Reply.Nothing> {
        try await self.contract.startCopyFromUrl(container: self.container, blob: self.blob, query, headers)
    }

    public func createAppendBlobReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CreateAppendBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.createAppendBlob(container: self.container, blob: self.blob, query, headers)
    }

    public func uploadBlockBlobReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders,
        _ request: [Byte]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.UploadBlockBlobHeaders, HTTP.Reply.Nothing> {
        try await self.contract.uploadBlockBlob(container: self.container, blob: self.blob, query, headers, request)
    }
}
