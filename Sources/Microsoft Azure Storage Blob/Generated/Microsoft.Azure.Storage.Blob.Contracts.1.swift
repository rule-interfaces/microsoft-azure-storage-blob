public import Byte
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
import Form_IETF_RFC_4648
import Form_IETF_RFC_9110
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import HTTP_Router_XML
public import IETF_RFC_4648
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import Microsoft_Azure_Storage_Blob_Contracts_1
import XML

extension MicrosoftAzureStorageBlobContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            func uploadPagesFromUrl(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.UploadPagesFromUrlHeaders, HTTP.Reply.Nothing>
            func changeLease(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerBlobQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerBlobHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ChangeLeaseContainerBlobHeaders, HTTP.Reply.Nothing>
            func submitBatch(
                _ query: MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchQueryHeaders,
                _ request: HTTP.Body.Media
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SubmitBatchQueryHeaders, [Byte]>
            func findBlobsByTags(
                _ query: MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQueryHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.FindBlobsByTagsQueryHeaders, Microsoft.Azure.Storage.Blob.FilteredBlobResponse>
            func stageBlockFromUrl(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.StageBlockFromUrlHeaders, HTTP.Reply.Nothing>
            func abortCopyFromUrl(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.AbortCopyFromUrlQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.AbortCopyFromUrlHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.AbortCopyFromUrlHeaders, HTTP.Reply.Nothing>
            func getAccountInfo(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerBlobQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerBlobHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders, HTTP.Reply.Nothing>
            func acquireLease(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerBlobQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerBlobHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.AcquireLeaseContainerBlobHeaders, HTTP.Reply.Nothing>
            func releaseLease(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerBlobQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerBlobHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ReleaseLeaseContainerBlobHeaders, HTTP.Reply.Nothing>
            func renewLease(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerBlobQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerBlobHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.RenewLeaseContainerBlobHeaders, HTTP.Reply.Nothing>
            func uploadPages(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders,
                _ request: [Byte]
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.UploadPagesHeaders, HTTP.Reply.Nothing>
            func deleteImmutabilityPolicy(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.DeleteImmutabilityPolicyQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.DeleteImmutabilityPolicyHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.DeleteImmutabilityPolicyHeaders, HTTP.Reply.Nothing>
            func clearPages(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.ClearPagesQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.ClearPagesHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ClearPagesHeaders, HTTP.Reply.Nothing>
            func getBlockList(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.GetBlockListQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetBlockListHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetBlockListHeaders, Microsoft.Azure.Storage.Blob.BlockList>
            func appendBlockFromUrl(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.AppendBlockFromUrlHeaders, HTTP.Reply.Nothing>
            func stageBlock(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.StageBlockQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.StageBlockHeaders,
                _ request: [Byte]
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.StageBlockHeaders, HTTP.Reply.Nothing>
            func setExpiry(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.SetExpiryQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetExpiryHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetExpiryHeaders, HTTP.Reply.Nothing>
            func setImmutabilityPolicy(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetImmutabilityPolicyHeaders, HTTP.Reply.Nothing>
            func copyIncremental(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.CopyIncrementalQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.CopyIncrementalHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CopyIncrementalHeaders, HTTP.Reply.Nothing>
            func changeLease(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerQueryHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ChangeLeaseContainerQueryHeaders, HTTP.Reply.Nothing>
            func acquireLease(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerQueryHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.AcquireLeaseContainerQueryHeaders, HTTP.Reply.Nothing>
            func releaseLease(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerQueryHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ReleaseLeaseContainerQueryHeaders, HTTP.Reply.Nothing>
            func renewLease(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerQueryHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.RenewLeaseContainerQueryHeaders, HTTP.Reply.Nothing>
            func breakLease(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerQueryHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.BreakLeaseContainerQueryHeaders, HTTP.Reply.Nothing>
            func breakLease(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerBlobQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerBlobHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.BreakLeaseContainerBlobHeaders, HTTP.Reply.Nothing>
            func listContainers(
                _ query: MicrosoftAzureStorageBlobContracts1.Request.ListContainersQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.ListContainersHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ListContainersHeaders, Microsoft.Azure.Storage.Blob.ListContainersResponse>
            func setLegalHold(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.SetLegalHoldQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetLegalHoldHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetLegalHoldHeaders, HTTP.Reply.Nothing>
            func resize(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.ResizeQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.ResizeHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ResizeHeaders, HTTP.Reply.Nothing>
            func setSequenceNumber(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetSequenceNumberHeaders, HTTP.Reply.Nothing>
            func setTier(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.SetTierQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetTierHeaders, HTTP.Reply.Nothing>
            func getLayout(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.GetLayoutQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetLayoutHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders, Microsoft.Azure.Storage.Blob.BlobLayout?>
            func getPageRanges(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetPageRangesHeaders, Microsoft.Azure.Storage.Blob.PageList>
            func appendBlock(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.AppendBlockQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.AppendBlockHeaders,
                _ request: [Byte]
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.AppendBlockHeaders, HTTP.Reply.Nothing>
            func commitBlockList(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders,
                _ request: [Microsoft.Azure.Storage.Blob.BlockLookup]
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CommitBlockListHeaders, HTTP.Reply.Nothing>
            func setMetadata(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetMetadataContainerBlobHeaders, HTTP.Reply.Nothing>
            func query(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.Query2,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.QueryHeaders,
                _ request: MicrosoftAzureStorageBlobContracts1.Request.Query
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders, [Byte]>
            func setProperties(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesContainerQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesContainerHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetPropertiesContainerHeaders, HTTP.Reply.Nothing>
            func seal(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.SealQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.SealHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SealHeaders, HTTP.Reply.Nothing>
            func getPageRangesDiff(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesDiffQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesDiffHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetPageRangesDiffHeaders, Microsoft.Azure.Storage.Blob.PageList>
            func createSnapshot(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CreateSnapshotHeaders, HTTP.Reply.Nothing>
            func setTags(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.SetTagsQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetTagsHeaders,
                _ request: MicrosoftAzureStorageBlobContracts1.Request.SetTags
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetTagsHeaders, HTTP.Reply.Nothing>
            func undelete(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.UndeleteQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.UndeleteHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.UndeleteHeaders, HTTP.Reply.Nothing>
            func getAccountInfo(
                _ query: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoQueryHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders, HTTP.Reply.Nothing>
            func getTags(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.GetTagsQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetTagsHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetTagsHeaders, Microsoft.Azure.Storage.Blob.BlobTags>
            func listBlobsByHierarchyArrow(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsByHierarchyArrowHeaders, [Byte]>
            func rename(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.RenameQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.RenameHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.RenameHeaders, HTTP.Reply.Nothing>
            func delete(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerQueryHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.DeleteContainerQueryHeaders, HTTP.Reply.Nothing>
            func listBlobsArrow(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsArrowHeaders, [Byte]>
            func setAccessPolicy(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.SetAccessPolicyQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetAccessPolicyHeaders,
                _ request: Microsoft.Azure.Storage.Blob.SignedIdentifiers?
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetAccessPolicyHeaders, HTTP.Reply.Nothing>
            func submitBatch(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchContainerQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchContainerHeaders,
                _ request: HTTP.Body.Media
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SubmitBatchContainerHeaders, [Byte]>
            func findBlobsByTags(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.FindBlobsByTagsContainerHeaders, Microsoft.Azure.Storage.Blob.FilteredBlobResponse>
            func listBlobsByHierarchy(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsByHierarchyHeaders, Microsoft.Azure.Storage.Blob.ListBlobsHierarchicalResponse>
            func getAccessPolicy(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.GetAccessPolicyQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetAccessPolicyHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetAccessPolicyHeaders, Microsoft.Azure.Storage.Blob.SignedIdentifiers>
            func listBlobs(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsHeaders, Microsoft.Azure.Storage.Blob.ListBlobsResponse>
            func getAccountInfo(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerQueryHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders, HTTP.Reply.Nothing>
            func setMetadata(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerQueryHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetMetadataContainerQueryHeaders, HTTP.Reply.Nothing>
            func restore(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.RestoreQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.RestoreHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.RestoreHeaders, HTTP.Reply.Nothing>
            func createSession(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.CreateSessionQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.CreateSessionHeaders,
                _ request: MicrosoftAzureStorageBlobContracts1.Request.CreateSession
            ) async throws(Microsoft.Azure.Storage.Blob.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CreateSessionHeaders, Microsoft.Azure.Storage.Blob.CreateSessionResponse>
            func create(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.CreateQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.CreateHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CreateHeaders, HTTP.Reply.Nothing>
            func getProperties(
                _ query: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesQueryHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesQueryHeaders, Microsoft.Azure.Storage.Blob.BlobServiceProperties>
            func setProperties(
                _ query: MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQuery2,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQueryHeaders,
                _ request: MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQuery
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetPropertiesQueryHeaders, HTTP.Reply.Nothing>
            func getStatistics(
                _ query: MicrosoftAzureStorageBlobContracts1.Request.GetStatisticsQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetStatisticsHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetStatisticsHeaders, Microsoft.Azure.Storage.Blob.StorageServiceStats>
            func getUserDelegationKey(
                _ query: MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKeyQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKeyHeaders,
                _ request: MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKey
            ) async throws(Microsoft.Azure.Storage.Blob.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetUserDelegationKeyHeaders, Microsoft.Azure.Storage.Blob.UserDelegationKey>
            func getProperties(
                container: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerQueryHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders, HTTP.Reply.Nothing>
            func download(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.DownloadQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.DownloadHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders, [Byte]>
            func copyFromUrl(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CopyFromUrlHeaders, HTTP.Reply.Nothing>
            func delete(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.DeleteContainerBlobHeaders, HTTP.Reply.Nothing>
            func getProperties(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders, HTTP.Reply.Nothing>
            func uploadBlockBlobFromUrl(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.UploadBlockBlobFromUrlHeaders, HTTP.Reply.Nothing>
            func createPageBlob(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CreatePageBlobHeaders, HTTP.Reply.Nothing>
            func startCopyFromUrl(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.StartCopyFromUrlHeaders, HTTP.Reply.Nothing>
            func createAppendBlob(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CreateAppendBlobHeaders, HTTP.Reply.Nothing>
            func uploadBlockBlob(
                container: String,
                blob: String,
                _ query: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobQuery,
                _ headers: MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders,
                _ request: [Byte]
            ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.UploadBlockBlobHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API: HTTP.Interface {}

extension MicrosoftAzureStorageBlobContracts.API.UploadPagesFromUrl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "page")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.UploadPagesFromUrlHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.UploadPagesFromUrlHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.ChangeLeaseContainerBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "lease")
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "x-ms-lease-action"), .init(unchecked: "change"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerBlobQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerBlobHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.ChangeLeaseContainerBlobHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.ChangeLeaseContainerBlobHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.SubmitBatchQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Query.Pair("comp", "batch")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchQueryHeaders.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.SubmitBatchQueryHeaders>, HTTP.Reply.Octets>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.SubmitBatchQueryHeaders.self), HTTP.Reply.Octets()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.FindBlobsByTagsQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Query.Pair("comp", "blobs")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQueryHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.FindBlobsByTagsQueryHeaders>,
                HTTP.Reply.XML<Microsoft.Azure.Storage.Blob.FilteredBlobResponse>
            >,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.FindBlobsByTagsQueryHeaders.self),
                HTTP.Reply.XML(Microsoft.Azure.Storage.Blob.FilteredBlobResponse.markup, as: "EnumerationResults")
            ),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.StageBlockFromUrl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "block")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.StageBlockFromUrlHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.StageBlockFromUrlHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.AbortCopyFromUrl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "copy")
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "x-ms-copy-action"), .init(unchecked: "abort"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.AbortCopyFromUrlQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.AbortCopyFromUrlHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.AbortCopyFromUrlHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.AbortCopyFromUrlHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.GetAccountInfoContainerBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("restype", "account")
        HTTP.Query.Pair("comp", "properties")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerBlobQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerBlobHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.AcquireLeaseContainerBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "lease")
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "x-ms-lease-action"), .init(unchecked: "acquire"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerBlobQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerBlobHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.AcquireLeaseContainerBlobHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.AcquireLeaseContainerBlobHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.ReleaseLeaseContainerBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "lease")
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "x-ms-lease-action"), .init(unchecked: "release"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerBlobQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerBlobHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.ReleaseLeaseContainerBlobHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.ReleaseLeaseContainerBlobHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.RenewLeaseContainerBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "lease")
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "x-ms-lease-action"), .init(unchecked: "renew"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerBlobQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerBlobHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.RenewLeaseContainerBlobHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.RenewLeaseContainerBlobHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.UploadPages: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "page")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.UploadPagesQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.UploadPagesHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.UploadPagesHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.DeleteImmutabilityPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "immutabilityPolicies")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.DeleteImmutabilityPolicyQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.DeleteImmutabilityPolicyHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.DeleteImmutabilityPolicyHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.DeleteImmutabilityPolicyHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.ClearPages: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "page")
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "x-ms-page-write"), .init(unchecked: "clear"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.ClearPagesQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.ClearPagesHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.ClearPagesHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.ClearPagesHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.GetBlockList: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "blocklist")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.GetBlockListQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.GetBlockListHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.GetBlockListHeaders>, HTTP.Reply.XML<Microsoft.Azure.Storage.Blob.BlockList>>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.GetBlockListHeaders.self), HTTP.Reply.XML(Microsoft.Azure.Storage.Blob.BlockList.markup, as: "BlockList")),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.AppendBlockFromUrl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "appendblock")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.AppendBlockFromUrlHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.AppendBlockFromUrlHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.StageBlock: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "block")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.StageBlockQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.StageBlockHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.StageBlockHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.StageBlockHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.SetExpiry: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "expiry")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.SetExpiryQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.SetExpiryHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.SetExpiryHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.SetExpiryHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.SetImmutabilityPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "immutabilityPolicies")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.SetImmutabilityPolicyHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.SetImmutabilityPolicyHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.SetImmutabilityPolicyHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.CopyIncremental: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "incrementalcopy")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.CopyIncrementalQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.CopyIncrementalHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.CopyIncrementalHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.CopyIncrementalHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.ChangeLeaseContainerQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Query.Pair("comp", "lease")
        HTTP.Query.Pair("restype", "container")
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "x-ms-lease-action"), .init(unchecked: "change"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerQueryHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.ChangeLeaseContainerQueryHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.ChangeLeaseContainerQueryHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.AcquireLeaseContainerQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Query.Pair("comp", "lease")
        HTTP.Query.Pair("restype", "container")
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "x-ms-lease-action"), .init(unchecked: "acquire"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerQueryHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.AcquireLeaseContainerQueryHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.AcquireLeaseContainerQueryHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.ReleaseLeaseContainerQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Query.Pair("comp", "lease")
        HTTP.Query.Pair("restype", "container")
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "x-ms-lease-action"), .init(unchecked: "release"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerQueryHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.ReleaseLeaseContainerQueryHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.ReleaseLeaseContainerQueryHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.RenewLeaseContainerQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Query.Pair("comp", "lease")
        HTTP.Query.Pair("restype", "container")
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "x-ms-lease-action"), .init(unchecked: "renew"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerQueryHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.RenewLeaseContainerQueryHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.RenewLeaseContainerQueryHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.BreakLeaseContainerQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Query.Pair("comp", "lease")
        HTTP.Query.Pair("restype", "container")
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "x-ms-lease-action"), .init(unchecked: "break"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerQueryHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.BreakLeaseContainerQueryHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.BreakLeaseContainerQueryHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.BreakLeaseContainerBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "lease")
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "x-ms-lease-action"), .init(unchecked: "break"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerBlobQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerBlobHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.BreakLeaseContainerBlobHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.BreakLeaseContainerBlobHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.ListContainers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Query.Pair("comp", "list")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.ListContainersQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.ListContainersHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.ListContainersHeaders>,
                HTTP.Reply.XML<Microsoft.Azure.Storage.Blob.ListContainersResponse>
            >,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.ListContainersHeaders.self),
                HTTP.Reply.XML(Microsoft.Azure.Storage.Blob.ListContainersResponse.markup, as: "EnumerationResults")
            ),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.SetLegalHold: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "legalhold")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.SetLegalHoldQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.SetLegalHoldHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.SetLegalHoldHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.SetLegalHoldHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Resize: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "properties")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.ResizeQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.ResizeHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.ResizeHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.ResizeHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.SetSequenceNumber: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "properties")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.SetSequenceNumberHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.SetSequenceNumberHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.SetSequenceNumberHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.SetTier: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "tier")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.SetTierQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.SetTierHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.SetTierHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.SetTierHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.GetLayout: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "layout")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.GetLayoutQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.GetLayoutHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders>,
                HTTP.Reply.Optional<HTTP.Reply.XML<Microsoft.Azure.Storage.Blob.BlobLayout>>
            >,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.self),
                HTTP.Reply.Optional(HTTP.Reply.XML(Microsoft.Azure.Storage.Blob.BlobLayout.markup, as: "BlobLayout"))
            ),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.GetPageRanges: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "pagelist")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.GetPageRangesHeaders>, HTTP.Reply.XML<Microsoft.Azure.Storage.Blob.PageList>>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.GetPageRangesHeaders.self), HTTP.Reply.XML(Microsoft.Azure.Storage.Blob.PageList.markup, as: "PageList")),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.AppendBlock: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "appendblock")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.AppendBlockQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.AppendBlockHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.AppendBlockHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.AppendBlockHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.CommitBlockList: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "blocklist")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(XML.Coder.list(of: Microsoft.Azure.Storage.Blob.BlockLookup.markup), as: "BlockList"))
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.CommitBlockListHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.CommitBlockListHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.SetMetadataContainerBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "metadata")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.SetMetadataContainerBlobHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.SetMetadataContainerBlobHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "query")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.Query2.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.QueryHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(MicrosoftAzureStorageBlobContracts1.Request.Query.markup, as: "QueryRequest"))
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders>, HTTP.Reply.Octets>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.self), HTTP.Reply.Octets()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.SetPropertiesContainer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "properties")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesContainerQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesContainerHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.SetPropertiesContainerHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.SetPropertiesContainerHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Seal: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "seal")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.SealQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.SealHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.SealHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.SealHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.GetPageRangesDiff: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "pagelist")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesDiffQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.GetPageRangesDiffHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.GetPageRangesDiffHeaders>, HTTP.Reply.XML<Microsoft.Azure.Storage.Blob.PageList>>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.GetPageRangesDiffHeaders.self),
                HTTP.Reply.XML(Microsoft.Azure.Storage.Blob.PageList.markup, as: "PageList")
            ),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.CreateSnapshot: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "snapshot")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.CreateSnapshotHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.CreateSnapshotHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.SetTags: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "tags")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.SetTagsQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.SetTagsHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(MicrosoftAzureStorageBlobContracts1.Request.SetTags.markup, as: "Tags"))
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.SetTagsHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.SetTagsHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Undelete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "undelete")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.UndeleteQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.UndeleteHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.UndeleteHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.UndeleteHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.GetAccountInfoQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Query.Pair("restype", "account")
        HTTP.Query.Pair("comp", "properties")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoQueryHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.GetTags: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("comp", "tags")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.GetTagsQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.GetTagsHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.GetTagsHeaders>, HTTP.Reply.XML<Microsoft.Azure.Storage.Blob.BlobTags>>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.GetTagsHeaders.self), HTTP.Reply.XML(Microsoft.Azure.Storage.Blob.BlobTags.markup, as: "Tags")),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.ListBlobsByHierarchyArrow: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.container
        HTTP.Query.Pair("restype", "container")
        HTTP.Query.Pair("comp", "list")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.apache.arrow.stream"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsByHierarchyArrowHeaders>, HTTP.Reply.Octets>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsByHierarchyArrowHeaders.self),
                HTTP.Reply.Octets(type: "application", subtype: "vnd.apache.arrow.stream")
            ),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Rename: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Query.Pair("restype", "container")
        HTTP.Query.Pair("comp", "rename")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.RenameQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.RenameHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.RenameHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.RenameHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.DeleteContainerQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.container
        HTTP.Query.Pair("restype", "container")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerQueryHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.DeleteContainerQueryHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.DeleteContainerQueryHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.ListBlobsArrow: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.container
        HTTP.Query.Pair("restype", "container")
        HTTP.Query.Pair("comp", "list")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.apache.arrow.stream"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsArrowHeaders>, HTTP.Reply.Octets>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsArrowHeaders.self), HTTP.Reply.Octets(type: "application", subtype: "vnd.apache.arrow.stream")),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.SetAccessPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Query.Pair("restype", "container")
        HTTP.Query.Pair("comp", "acl")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.SetAccessPolicyQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.SetAccessPolicyHeaders.self)
        HTTP.Body.Optional(HTTP.Body.Coded(HTTP.Body.XML(Microsoft.Azure.Storage.Blob.SignedIdentifiers.markup, as: "SignedIdentifiers")))
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.SetAccessPolicyHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.SetAccessPolicyHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.SubmitBatchContainer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        \.container
        HTTP.Query.Pair("restype", "container")
        HTTP.Query.Pair("comp", "batch")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchContainerQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchContainerHeaders.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.SubmitBatchContainerHeaders>, HTTP.Reply.Octets>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.SubmitBatchContainerHeaders.self), HTTP.Reply.Octets()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.FindBlobsByTagsContainer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.container
        HTTP.Query.Pair("restype", "container")
        HTTP.Query.Pair("comp", "blobs")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.FindBlobsByTagsContainerHeaders>,
                HTTP.Reply.XML<Microsoft.Azure.Storage.Blob.FilteredBlobResponse>
            >,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.FindBlobsByTagsContainerHeaders.self),
                HTTP.Reply.XML(Microsoft.Azure.Storage.Blob.FilteredBlobResponse.markup, as: "EnumerationResults")
            ),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.ListBlobsByHierarchy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.container
        HTTP.Query.Pair("restype", "container")
        HTTP.Query.Pair("comp", "list")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsByHierarchyHeaders>,
                HTTP.Reply.XML<Microsoft.Azure.Storage.Blob.ListBlobsHierarchicalResponse>
            >,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsByHierarchyHeaders.self),
                HTTP.Reply.XML(Microsoft.Azure.Storage.Blob.ListBlobsHierarchicalResponse.markup, as: "EnumerationResults")
            ),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.GetAccessPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.container
        HTTP.Query.Pair("restype", "container")
        HTTP.Query.Pair("comp", "acl")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.GetAccessPolicyQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.GetAccessPolicyHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.GetAccessPolicyHeaders>,
                HTTP.Reply.XML<Microsoft.Azure.Storage.Blob.SignedIdentifiers>
            >,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.GetAccessPolicyHeaders.self),
                HTTP.Reply.XML(Microsoft.Azure.Storage.Blob.SignedIdentifiers.markup, as: "SignedIdentifiers")
            ),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.ListBlobs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.container
        HTTP.Query.Pair("restype", "container")
        HTTP.Query.Pair("comp", "list")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.ListBlobsQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.ListBlobsHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsHeaders>, HTTP.Reply.XML<Microsoft.Azure.Storage.Blob.ListBlobsResponse>>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsHeaders.self),
                HTTP.Reply.XML(Microsoft.Azure.Storage.Blob.ListBlobsResponse.markup, as: "EnumerationResults")
            ),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.GetAccountInfoContainerQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.container
        HTTP.Query.Pair("restype", "account")
        HTTP.Query.Pair("comp", "properties")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerQueryHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.SetMetadataContainerQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Query.Pair("restype", "container")
        HTTP.Query.Pair("comp", "metadata")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerQueryHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.SetMetadataContainerQueryHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.SetMetadataContainerQueryHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Query.Pair("restype", "container")
        HTTP.Query.Pair("comp", "undelete")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.RestoreQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.RestoreHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.RestoreHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.RestoreHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.CreateSession: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        \.container
        HTTP.Query.Pair("restype", "container")
        HTTP.Query.Pair("comp", "session")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.CreateSessionQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.CreateSessionHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(MicrosoftAzureStorageBlobContracts1.Request.CreateSession.markup, as: "CreateSessionRequest"))
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.CreateSessionHeaders>,
                HTTP.Reply.XML<Microsoft.Azure.Storage.Blob.CreateSessionResponse>
            >,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.CreateSessionHeaders.self),
                HTTP.Reply.XML(Microsoft.Azure.Storage.Blob.CreateSessionResponse.markup, as: "CreateSessionResult")
            ),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Query.Pair("restype", "container")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.CreateQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.CreateHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.CreateHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.CreateHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.GetPropertiesQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Query.Pair("restype", "service")
        HTTP.Query.Pair("comp", "properties")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesQueryHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesQueryHeaders>,
                HTTP.Reply.XML<Microsoft.Azure.Storage.Blob.BlobServiceProperties>
            >,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesQueryHeaders.self),
                HTTP.Reply.XML(Microsoft.Azure.Storage.Blob.BlobServiceProperties.markup, as: "StorageServiceProperties")
            ),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.SetPropertiesQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Query.Pair("restype", "service")
        HTTP.Query.Pair("comp", "properties")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQuery2.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQueryHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQuery.markup, as: "StorageServiceProperties"))
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.SetPropertiesQueryHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.SetPropertiesQueryHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.GetStatistics: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Query.Pair("restype", "service")
        HTTP.Query.Pair("comp", "stats")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.GetStatisticsQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.GetStatisticsHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.GetStatisticsHeaders>,
                HTTP.Reply.XML<Microsoft.Azure.Storage.Blob.StorageServiceStats>
            >,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.GetStatisticsHeaders.self),
                HTTP.Reply.XML(Microsoft.Azure.Storage.Blob.StorageServiceStats.markup, as: "StorageServiceStats")
            ),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.GetUserDelegationKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Query.Pair("restype", "service")
        HTTP.Query.Pair("comp", "userdelegationkey")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKeyQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKeyHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKey.markup, as: "KeyInfo"))
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.GetUserDelegationKeyHeaders>,
                HTTP.Reply.XML<Microsoft.Azure.Storage.Blob.UserDelegationKey>
            >,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.GetUserDelegationKeyHeaders.self),
                HTTP.Reply.XML(Microsoft.Azure.Storage.Blob.UserDelegationKey.markup, as: "UserDelegationKey")
            ),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.GetPropertiesContainerQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.container
        HTTP.Query.Pair("restype", "container")
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerQueryHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Download: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.DownloadQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.DownloadHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders>, HTTP.Reply.Octets>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.self), HTTP.Reply.Octets()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.CopyFromUrl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "x-ms-requires-sync"), .init(unchecked: "true"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.CopyFromUrlHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.CopyFromUrlHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.DeleteContainerBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerBlobHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.DeleteContainerBlobHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.DeleteContainerBlobHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.GetPropertiesContainerBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.UploadBlockBlobFromUrl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.UploadBlockBlobFromUrlHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.UploadBlockBlobFromUrlHeaders.self), HTTP.Reply.Nothing()),
            or: Microsoft.Azure.Storage.Blob.Failure.refusal
        )
    }
}

extension MicrosoftAzureStorageBlobContracts.API.CreatePageBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "x-ms-blob-type"), .init(unchecked: "PageBlob"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.CreatePageBlobHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.CreatePageBlobHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.StartCopyFromUrl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.StartCopyFromUrlHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.StartCopyFromUrlHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.StartCopyFromUrlHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.CreateAppendBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "x-ms-blob-type"), .init(unchecked: "AppendBlob"))
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.CreateAppendBlobHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.CreateAppendBlobHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.UploadBlockBlob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.container
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobQuery.self)
        HTTP.Header.record(MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureStorageBlobContracts.API.Reply.UploadBlockBlobHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.Storage.Blob.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureStorageBlobContracts.API.Reply.UploadBlockBlobHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.Storage.Blob.Failure.refusal)
    }
}

extension MicrosoftAzureStorageBlobContracts.API {
    public enum Reply {}
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct UploadPagesFromUrlHeaders: Hashable, HTTP.Header.Record {
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobSequenceNumber: Int64?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var encryptionKeySha256: String?
        public var encryptionScope: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestServerEncrypted: Bool?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobSequenceNumber: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobSequenceNumber = blobSequenceNumber
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct ChangeLeaseContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct SubmitBatchQueryHeaders: Hashable, HTTP.Header.Record {
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentType: String?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, contentType: String? = nil) {
            self.clientRequestId = clientRequestId
            self.requestId = requestId
            self.contentType = contentType
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct FindBlobsByTagsQueryHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct StageBlockFromUrlHeaders: Hashable, HTTP.Header.Record {
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var encryptionKeySha256: String?
        public var encryptionScope: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestServerEncrypted: Bool?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct AbortCopyFromUrlHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct GetAccountInfoContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var accountKind: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders.Values.AccountKind?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isHnsEnabled: Bool?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var skuName: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders.Values.SkuName?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accountKind: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders.Values.AccountKind? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isHnsEnabled: Bool? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            skuName: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders.Values.SkuName? = nil
        ) {
            self.date = date
            self.accountKind = accountKind
            self.clientRequestId = clientRequestId
            self.isHnsEnabled = isHnsEnabled
            self.requestId = requestId
            self.skuName = skuName
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct AcquireLeaseContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct ReleaseLeaseContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct RenewLeaseContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct UploadPagesHeaders: Hashable, HTTP.Header.Record {
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobSequenceNumber: Int64?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var encryptionKeySha256: String?
        public var encryptionScope: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestServerEncrypted: Bool?
        public var structuredBody: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobSequenceNumber: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            structuredBody: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobSequenceNumber = blobSequenceNumber
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.structuredBody = structuredBody
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct DeleteImmutabilityPolicyHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct ClearPagesHeaders: Hashable, HTTP.Header.Record {
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobSequenceNumber: Int64?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobSequenceNumber: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobSequenceNumber = blobSequenceNumber
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct GetBlockListHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobContentLength: Int64?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobContentLength: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobContentLength = blobContentLength
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct AppendBlockFromUrlHeaders: Hashable, HTTP.Header.Record {
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobAppendOffset: String?
        public var blobCommittedBlockCount: Int32?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var encryptionKeySha256: String?
        public var encryptionScope: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestServerEncrypted: Bool?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobAppendOffset: String? = nil,
            blobCommittedBlockCount: Int32? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobAppendOffset = blobAppendOffset
            self.blobCommittedBlockCount = blobCommittedBlockCount
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct StageBlockHeaders: Hashable, HTTP.Header.Record {
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var encryptionKeySha256: String?
        public var encryptionScope: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestServerEncrypted: Bool?
        public var structuredBody: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            structuredBody: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.structuredBody = structuredBody
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct SetExpiryHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct SetImmutabilityPolicyHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts.API.Reply.SetImmutabilityPolicyHeaders.Values.ImmutabilityPolicyMode?
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts.API.Reply.SetImmutabilityPolicyHeaders.Values.ImmutabilityPolicyMode? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct CopyIncrementalHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var copyId: String?
        public var copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.CopyIncrementalHeaders.Values.CopyStatus?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            copyId: String? = nil,
            copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.CopyIncrementalHeaders.Values.CopyStatus? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.copyId = copyId
            self.copyStatus = copyStatus
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct ChangeLeaseContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct AcquireLeaseContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct ReleaseLeaseContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct RenewLeaseContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseId: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct BreakLeaseContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseTime: Int32?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseTime: Int32? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.leaseTime = leaseTime
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct BreakLeaseContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var leaseTime: Int32?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseTime: Int32? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.leaseTime = leaseTime
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct ListContainersHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct SetLegalHoldHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var legalHold: Bool?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            legalHold: Bool? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.legalHold = legalHold
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct ResizeHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobSequenceNumber: Int64?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobSequenceNumber: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobSequenceNumber = blobSequenceNumber
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct SetSequenceNumberHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobSequenceNumber: Int64?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobSequenceNumber: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobSequenceNumber = blobSequenceNumber
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct SetTierHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct GetLayoutHeaders: Hashable, HTTP.Header.Record {
        public var acceptRanges: String?
        public var cacheControl: String?
        public var contentDisposition: String?
        public var contentEncoding: String?
        public var contentLanguage: String?
        public var contentLength: Int64?
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var accessTier: String?
        public var accessTierChangeTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var accessTierInferred: Bool?
        public var archiveStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.ArchiveStatus?
        public var blobCommittedBlockCount: Int32?
        public var blobContentEncoding: String?
        public var blobContentLength: Int64?
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var blobContentType: String?
        public var blobCreationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobSealed: Bool?
        public var blobSequenceNumber: Int64?
        public var blobType: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.BlobType?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var copyDestinationSnapshot: String?
        public var copyId: String?
        public var copyProgress: String?
        public var copySource: String?
        public var copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.CopyStatus?
        public var copyStatusDescription: String?
        public var creationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var encryptionKeySha256: String?
        public var encryptionScope: String?
        public var expiryTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.ImmutabilityPolicyMode?
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var incrementalCopy: Bool?
        public var isCurrentVersion: Bool?
        public var lastAccessTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.LeaseDuration?
        public var leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.LeaseState?
        public var leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.LeaseStatus?
        public var legalHold: Bool?
        public var orPolicyId: String?
        public var rehydratePriority: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.RehydratePriority?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var serverEncrypted: Bool?
        public var smartAccessTier: String?
        public var tagCount: Int64?
        public var versionId: String?
        public var metadata: [String: String]
        public var objectReplication: [String: String]

        @inline(never)
        public init(
            acceptRanges: String? = nil,
            cacheControl: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentLength: Int64? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accessTier: String? = nil,
            accessTierChangeTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accessTierInferred: Bool? = nil,
            archiveStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.ArchiveStatus? = nil,
            blobCommittedBlockCount: Int32? = nil,
            blobContentEncoding: String? = nil,
            blobContentLength: Int64? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobContentType: String? = nil,
            blobCreationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobSealed: Bool? = nil,
            blobSequenceNumber: Int64? = nil,
            blobType: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.BlobType? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            copyDestinationSnapshot: String? = nil,
            copyId: String? = nil,
            copyProgress: String? = nil,
            copySource: String? = nil,
            copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.CopyStatus? = nil,
            copyStatusDescription: String? = nil,
            creationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            expiryTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.ImmutabilityPolicyMode? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            incrementalCopy: Bool? = nil,
            isCurrentVersion: Bool? = nil,
            lastAccessTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.LeaseDuration? = nil,
            leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.LeaseState? = nil,
            leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.LeaseStatus? = nil,
            legalHold: Bool? = nil,
            orPolicyId: String? = nil,
            rehydratePriority: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.RehydratePriority? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            serverEncrypted: Bool? = nil,
            smartAccessTier: String? = nil,
            tagCount: Int64? = nil,
            versionId: String? = nil,
            metadata: [String: String] = [:],
            objectReplication: [String: String] = [:]
        ) {
            self.acceptRanges = acceptRanges
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentLength = contentLength
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.accessTier = accessTier
            self.accessTierChangeTime = accessTierChangeTime
            self.accessTierInferred = accessTierInferred
            self.archiveStatus = archiveStatus
            self.blobCommittedBlockCount = blobCommittedBlockCount
            self.blobContentEncoding = blobContentEncoding
            self.blobContentLength = blobContentLength
            self.blobContentMd5 = blobContentMd5
            self.blobContentType = blobContentType
            self.blobCreationTime = blobCreationTime
            self.blobSealed = blobSealed
            self.blobSequenceNumber = blobSequenceNumber
            self.blobType = blobType
            self.clientRequestId = clientRequestId
            self.copyCompletionTime = copyCompletionTime
            self.copyDestinationSnapshot = copyDestinationSnapshot
            self.copyId = copyId
            self.copyProgress = copyProgress
            self.copySource = copySource
            self.copyStatus = copyStatus
            self.copyStatusDescription = copyStatusDescription
            self.creationTime = creationTime
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.expiryTime = expiryTime
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.incrementalCopy = incrementalCopy
            self.isCurrentVersion = isCurrentVersion
            self.lastAccessTime = lastAccessTime
            self.leaseDuration = leaseDuration
            self.leaseState = leaseState
            self.leaseStatus = leaseStatus
            self.legalHold = legalHold
            self.orPolicyId = orPolicyId
            self.rehydratePriority = rehydratePriority
            self.requestId = requestId
            self.serverEncrypted = serverEncrypted
            self.smartAccessTier = smartAccessTier
            self.tagCount = tagCount
            self.versionId = versionId
            self.metadata = metadata
            self.objectReplication = objectReplication
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct GetPageRangesHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobContentLength: Int64?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobContentLength: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobContentLength = blobContentLength
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct AppendBlockHeaders: Hashable, HTTP.Header.Record {
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobAppendOffset: String?
        public var blobCommittedBlockCount: Int32?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var encryptionKeySha256: String?
        public var encryptionScope: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestServerEncrypted: Bool?
        public var structuredBody: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobAppendOffset: String? = nil,
            blobCommittedBlockCount: Int32? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            structuredBody: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobAppendOffset = blobAppendOffset
            self.blobCommittedBlockCount = blobCommittedBlockCount
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.structuredBody = structuredBody
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct CommitBlockListHeaders: Hashable, HTTP.Header.Record {
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var encryptionKeySha256: String?
        public var encryptionScope: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestServerEncrypted: Bool?
        public var versionId: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            versionId: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct SetMetadataContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var encryptionKeySha256: String?
        public var encryptionScope: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestServerEncrypted: Bool?
        public var versionId: String?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            versionId: String? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct QueryHeaders: Hashable, HTTP.Header.Record {
        public var acceptRanges: String?
        public var cacheControl: String?
        public var contentDisposition: String?
        public var contentEncoding: String?
        public var contentLanguage: String?
        public var contentLength: Int64?
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var contentRange: String?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobCommittedBlockCount: Int32?
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var blobSequenceNumber: Int64?
        public var blobType: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.BlobType?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var copyId: String?
        public var copyProgress: String?
        public var copySource: String?
        public var copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.CopyStatus?
        public var copyStatusDescription: String?
        public var encryptionKeySha256: String?
        public var encryptionScope: String?
        public var leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.LeaseDuration?
        public var leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.LeaseState?
        public var leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.LeaseStatus?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var serverEncrypted: Bool?
        public var metadata: [String: String]

        public init(
            acceptRanges: String? = nil,
            cacheControl: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentLength: Int64? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentRange: String? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobCommittedBlockCount: Int32? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobSequenceNumber: Int64? = nil,
            blobType: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.BlobType? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            copyId: String? = nil,
            copyProgress: String? = nil,
            copySource: String? = nil,
            copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.CopyStatus? = nil,
            copyStatusDescription: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.LeaseDuration? = nil,
            leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.LeaseState? = nil,
            leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.LeaseStatus? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            serverEncrypted: Bool? = nil,
            metadata: [String: String] = [:]
        ) {
            self.acceptRanges = acceptRanges
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentLength = contentLength
            self.contentMd5 = contentMd5
            self.contentRange = contentRange
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobCommittedBlockCount = blobCommittedBlockCount
            self.blobContentMd5 = blobContentMd5
            self.blobSequenceNumber = blobSequenceNumber
            self.blobType = blobType
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.copyCompletionTime = copyCompletionTime
            self.copyId = copyId
            self.copyProgress = copyProgress
            self.copySource = copySource
            self.copyStatus = copyStatus
            self.copyStatusDescription = copyStatusDescription
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.leaseDuration = leaseDuration
            self.leaseState = leaseState
            self.leaseStatus = leaseStatus
            self.requestId = requestId
            self.serverEncrypted = serverEncrypted
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct SetPropertiesContainerHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobSequenceNumber: Int64?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobSequenceNumber: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobSequenceNumber = blobSequenceNumber
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct SealHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobSealed: Bool?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobSealed: Bool? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobSealed = blobSealed
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct GetPageRangesDiffHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobContentLength: Int64?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobContentLength: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobContentLength = blobContentLength
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct CreateSnapshotHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestServerEncrypted: Bool?
        public var snapshot: String?
        public var versionId: String?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            snapshot: String? = nil,
            versionId: String? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.snapshot = snapshot
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct SetTagsHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct UndeleteHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct GetAccountInfoQueryHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var accountKind: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders.Values.AccountKind?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isHnsEnabled: Bool?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var skuName: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders.Values.SkuName?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accountKind: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders.Values.AccountKind? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isHnsEnabled: Bool? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            skuName: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders.Values.SkuName? = nil
        ) {
            self.date = date
            self.accountKind = accountKind
            self.clientRequestId = clientRequestId
            self.isHnsEnabled = isHnsEnabled
            self.requestId = requestId
            self.skuName = skuName
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct GetTagsHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct ListBlobsByHierarchyArrowHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct RenameHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct DeleteContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct ListBlobsArrowHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct SetAccessPolicyHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct SubmitBatchContainerHeaders: Hashable, HTTP.Header.Record {
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentType: String?

        public init(requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, contentType: String? = nil) {
            self.requestId = requestId
            self.contentType = contentType
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct FindBlobsByTagsContainerHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct ListBlobsByHierarchyHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct GetAccessPolicyHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobPublicAccess: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccessPolicyHeaders.Values.BlobPublicAccess?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobPublicAccess: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccessPolicyHeaders.Values.BlobPublicAccess? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobPublicAccess = blobPublicAccess
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct ListBlobsHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct GetAccountInfoContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var accountKind: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders.Values.AccountKind?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isHnsEnabled: Bool?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var skuName: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders.Values.SkuName?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accountKind: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders.Values.AccountKind? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isHnsEnabled: Bool? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            skuName: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders.Values.SkuName? = nil
        ) {
            self.date = date
            self.accountKind = accountKind
            self.clientRequestId = clientRequestId
            self.isHnsEnabled = isHnsEnabled
            self.requestId = requestId
            self.skuName = skuName
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct SetMetadataContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct RestoreHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct CreateSessionHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct GetPropertiesQueryHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct SetPropertiesQueryHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct GetStatisticsHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct GetUserDelegationKeyHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct GetPropertiesContainerQueryHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var blobPublicAccess: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.BlobPublicAccess?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var defaultEncryptionScope: String?
        public var denyEncryptionScopeOverride: Bool?
        public var hasImmutabilityPolicy: Bool?
        public var hasLegalHold: Bool?
        public var immutableStorageWithVersioningEnabled: Bool?
        public var leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.LeaseDuration?
        public var leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.LeaseState?
        public var leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.LeaseStatus?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadata: [String: String]

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobPublicAccess: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.BlobPublicAccess? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            defaultEncryptionScope: String? = nil,
            denyEncryptionScopeOverride: Bool? = nil,
            hasImmutabilityPolicy: Bool? = nil,
            hasLegalHold: Bool? = nil,
            immutableStorageWithVersioningEnabled: Bool? = nil,
            leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.LeaseDuration? = nil,
            leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.LeaseState? = nil,
            leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.LeaseStatus? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadata: [String: String] = [:]
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobPublicAccess = blobPublicAccess
            self.clientRequestId = clientRequestId
            self.defaultEncryptionScope = defaultEncryptionScope
            self.denyEncryptionScopeOverride = denyEncryptionScopeOverride
            self.hasImmutabilityPolicy = hasImmutabilityPolicy
            self.hasLegalHold = hasLegalHold
            self.immutableStorageWithVersioningEnabled = immutableStorageWithVersioningEnabled
            self.leaseDuration = leaseDuration
            self.leaseState = leaseState
            self.leaseStatus = leaseStatus
            self.requestId = requestId
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct DownloadHeaders: Hashable, HTTP.Header.Record {
        public var acceptRanges: String?
        public var cacheControl: String?
        public var contentDisposition: String?
        public var contentEncoding: String?
        public var contentLanguage: String?
        public var contentLength: Int64?
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var contentRange: String?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var accessTier: String?
        public var accessTierChangeTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var accessTierInferred: Bool?
        public var blobCommittedBlockCount: Int32?
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var blobSealed: Bool?
        public var blobSequenceNumber: Int64?
        public var blobType: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.BlobType?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var copyId: String?
        public var copyProgress: String?
        public var copySource: String?
        public var copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.CopyStatus?
        public var copyStatusDescription: String?
        public var creationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var downloadHint: String?
        public var encryptionKeySha256: String?
        public var encryptionScope: String?
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.ImmutabilityPolicyMode?
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var isCurrentVersion: Bool?
        public var lastAccessTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.LeaseDuration?
        public var leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.LeaseState?
        public var leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.LeaseStatus?
        public var legalHold: Bool?
        public var orPolicyId: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var serverEncrypted: Bool?
        public var smartAccessTier: String?
        public var structuredBody: String?
        public var structuredContentLength: Int64?
        public var tagCount: Int64?
        public var versionId: String?
        public var metadata: [String: String]
        public var objectReplication: [String: String]

        @inline(never)
        public init(
            acceptRanges: String? = nil,
            cacheControl: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentLength: Int64? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentRange: String? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accessTier: String? = nil,
            accessTierChangeTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accessTierInferred: Bool? = nil,
            blobCommittedBlockCount: Int32? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobSealed: Bool? = nil,
            blobSequenceNumber: Int64? = nil,
            blobType: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.BlobType? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            copyId: String? = nil,
            copyProgress: String? = nil,
            copySource: String? = nil,
            copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.CopyStatus? = nil,
            copyStatusDescription: String? = nil,
            creationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            downloadHint: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.ImmutabilityPolicyMode? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            isCurrentVersion: Bool? = nil,
            lastAccessTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.LeaseDuration? = nil,
            leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.LeaseState? = nil,
            leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.LeaseStatus? = nil,
            legalHold: Bool? = nil,
            orPolicyId: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            serverEncrypted: Bool? = nil,
            smartAccessTier: String? = nil,
            structuredBody: String? = nil,
            structuredContentLength: Int64? = nil,
            tagCount: Int64? = nil,
            versionId: String? = nil,
            metadata: [String: String] = [:],
            objectReplication: [String: String] = [:]
        ) {
            self.acceptRanges = acceptRanges
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentLength = contentLength
            self.contentMd5 = contentMd5
            self.contentRange = contentRange
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.accessTier = accessTier
            self.accessTierChangeTime = accessTierChangeTime
            self.accessTierInferred = accessTierInferred
            self.blobCommittedBlockCount = blobCommittedBlockCount
            self.blobContentMd5 = blobContentMd5
            self.blobSealed = blobSealed
            self.blobSequenceNumber = blobSequenceNumber
            self.blobType = blobType
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.copyCompletionTime = copyCompletionTime
            self.copyId = copyId
            self.copyProgress = copyProgress
            self.copySource = copySource
            self.copyStatus = copyStatus
            self.copyStatusDescription = copyStatusDescription
            self.creationTime = creationTime
            self.downloadHint = downloadHint
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.isCurrentVersion = isCurrentVersion
            self.lastAccessTime = lastAccessTime
            self.leaseDuration = leaseDuration
            self.leaseState = leaseState
            self.leaseStatus = leaseStatus
            self.legalHold = legalHold
            self.orPolicyId = orPolicyId
            self.requestId = requestId
            self.serverEncrypted = serverEncrypted
            self.smartAccessTier = smartAccessTier
            self.structuredBody = structuredBody
            self.structuredContentLength = structuredContentLength
            self.tagCount = tagCount
            self.versionId = versionId
            self.metadata = metadata
            self.objectReplication = objectReplication
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct CopyFromUrlHeaders: Hashable, HTTP.Header.Record {
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var copyId: String?
        public var copyStatus: String?
        public var encryptionScope: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var versionId: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            copyId: String? = nil,
            copyStatus: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            versionId: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.copyId = copyId
            self.copyStatus = copyStatus
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct DeleteContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct GetPropertiesContainerBlobHeaders: Hashable, HTTP.Header.Record {
        public var acceptRanges: String?
        public var cacheControl: String?
        public var contentDisposition: String?
        public var contentEncoding: String?
        public var contentLanguage: String?
        public var contentLength: Int64?
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var contentType: String?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var accessTier: String?
        public var accessTierChangeTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var accessTierInferred: Bool?
        public var archiveStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.ArchiveStatus?
        public var blobCommittedBlockCount: Int32?
        public var blobSealed: Bool?
        public var blobSequenceNumber: Int64?
        public var blobType: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.BlobType?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var copyDestinationSnapshot: String?
        public var copyId: String?
        public var copyProgress: String?
        public var copySource: String?
        public var copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.CopyStatus?
        public var copyStatusDescription: String?
        public var creationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var encryptionKeySha256: String?
        public var encryptionScope: String?
        public var expiryTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.ImmutabilityPolicyMode?
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var incrementalCopy: Bool?
        public var isCurrentVersion: Bool?
        public var lastAccessTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.LeaseDuration?
        public var leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.LeaseState?
        public var leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.LeaseStatus?
        public var legalHold: Bool?
        public var orPolicyId: String?
        public var rehydratePriority: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.RehydratePriority?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var serverEncrypted: Bool?
        public var smartAccessTier: String?
        public var tagCount: Int64?
        public var versionId: String?
        public var metadata: [String: String]
        public var objectReplication: [String: String]

        @inline(never)
        public init(
            acceptRanges: String? = nil,
            cacheControl: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentLength: Int64? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentType: String? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accessTier: String? = nil,
            accessTierChangeTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accessTierInferred: Bool? = nil,
            archiveStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.ArchiveStatus? = nil,
            blobCommittedBlockCount: Int32? = nil,
            blobSealed: Bool? = nil,
            blobSequenceNumber: Int64? = nil,
            blobType: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.BlobType? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            copyDestinationSnapshot: String? = nil,
            copyId: String? = nil,
            copyProgress: String? = nil,
            copySource: String? = nil,
            copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.CopyStatus? = nil,
            copyStatusDescription: String? = nil,
            creationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            expiryTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.ImmutabilityPolicyMode? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            incrementalCopy: Bool? = nil,
            isCurrentVersion: Bool? = nil,
            lastAccessTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.LeaseDuration? = nil,
            leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.LeaseState? = nil,
            leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.LeaseStatus? = nil,
            legalHold: Bool? = nil,
            orPolicyId: String? = nil,
            rehydratePriority: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.RehydratePriority? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            serverEncrypted: Bool? = nil,
            smartAccessTier: String? = nil,
            tagCount: Int64? = nil,
            versionId: String? = nil,
            metadata: [String: String] = [:],
            objectReplication: [String: String] = [:]
        ) {
            self.acceptRanges = acceptRanges
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentLength = contentLength
            self.contentMd5 = contentMd5
            self.contentType = contentType
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.accessTier = accessTier
            self.accessTierChangeTime = accessTierChangeTime
            self.accessTierInferred = accessTierInferred
            self.archiveStatus = archiveStatus
            self.blobCommittedBlockCount = blobCommittedBlockCount
            self.blobSealed = blobSealed
            self.blobSequenceNumber = blobSequenceNumber
            self.blobType = blobType
            self.clientRequestId = clientRequestId
            self.copyCompletionTime = copyCompletionTime
            self.copyDestinationSnapshot = copyDestinationSnapshot
            self.copyId = copyId
            self.copyProgress = copyProgress
            self.copySource = copySource
            self.copyStatus = copyStatus
            self.copyStatusDescription = copyStatusDescription
            self.creationTime = creationTime
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.expiryTime = expiryTime
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.incrementalCopy = incrementalCopy
            self.isCurrentVersion = isCurrentVersion
            self.lastAccessTime = lastAccessTime
            self.leaseDuration = leaseDuration
            self.leaseState = leaseState
            self.leaseStatus = leaseStatus
            self.legalHold = legalHold
            self.orPolicyId = orPolicyId
            self.rehydratePriority = rehydratePriority
            self.requestId = requestId
            self.serverEncrypted = serverEncrypted
            self.smartAccessTier = smartAccessTier
            self.tagCount = tagCount
            self.versionId = versionId
            self.metadata = metadata
            self.objectReplication = objectReplication
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct UploadBlockBlobFromUrlHeaders: Hashable, HTTP.Header.Record {
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var encryptionKeySha256: String?
        public var encryptionScope: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestServerEncrypted: Bool?
        public var versionId: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            versionId: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct CreatePageBlobHeaders: Hashable, HTTP.Header.Record {
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var encryptionKeySha256: String?
        public var encryptionScope: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestServerEncrypted: Bool?
        public var versionId: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            versionId: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct StartCopyFromUrlHeaders: Hashable, HTTP.Header.Record {
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var copyId: String?
        public var copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.StartCopyFromUrlHeaders.Values.CopyStatus?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var versionId: String?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            copyId: String? = nil,
            copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.StartCopyFromUrlHeaders.Values.CopyStatus? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            versionId: String? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.copyId = copyId
            self.copyStatus = copyStatus
            self.requestId = requestId
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct CreateAppendBlobHeaders: Hashable, HTTP.Header.Record {
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var encryptionKeySha256: String?
        public var encryptionScope: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestServerEncrypted: Bool?
        public var versionId: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            versionId: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply {
    public struct UploadBlockBlobHeaders: Hashable, HTTP.Header.Record {
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var eTag: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        public var encryptionKeySha256: String?
        public var encryptionScope: String?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestServerEncrypted: Bool?
        public var structuredBody: String?
        public var versionId: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            structuredBody: String? = nil,
            versionId: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.structuredBody = structuredBody
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.UploadPagesFromUrlHeaders {
    public static var names: [String] {
        [
            "Content-MD5",
            "Date",
            "ETag",
            "Last-Modified",
            "x-ms-blob-sequence-number",
            "x-ms-client-request-id",
            "x-ms-content-crc64",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-scope",
            "x-ms-request-id",
            "x-ms-request-server-encrypted",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            contentMd5: values.contentMd5,
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            blobSequenceNumber: values.blobSequenceNumber,
            clientRequestId: values.clientRequestId,
            contentCrc64: values.contentCrc64,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionScope: values.encryptionScope,
            requestId: values.requestId,
            requestServerEncrypted: values.requestServerEncrypted
        )
    }

    public var values: Values {
        .init(
            contentMd5: contentMd5,
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            blobSequenceNumber: blobSequenceNumber,
            clientRequestId: clientRequestId,
            contentCrc64: contentCrc64,
            encryptionKeySha256: encryptionKeySha256,
            encryptionScope: encryptionScope,
            requestId: requestId,
            requestServerEncrypted: requestServerEncrypted
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.UploadPagesFromUrlHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-sequence-number")
        public var blobSequenceNumber: Int64?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-server-encrypted")
        public var requestServerEncrypted: Bool?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobSequenceNumber: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobSequenceNumber = blobSequenceNumber
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ChangeLeaseContainerBlobHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-lease-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, eTag: values.eTag, lastModified: values.lastModified, clientRequestId: values.clientRequestId, leaseId: values.leaseId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, clientRequestId: clientRequestId, leaseId: leaseId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ChangeLeaseContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SubmitBatchQueryHeaders {
    public static var names: [String] { ["x-ms-client-request-id", "x-ms-request-id", "Content-Type"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(clientRequestId: values.clientRequestId, requestId: values.requestId, contentType: values.contentType)
    }

    public var values: Values { .init(clientRequestId: clientRequestId, requestId: requestId, contentType: contentType) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SubmitBatchQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Content-Type")
        public var contentType: String?

        public init(clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, contentType: String? = nil) {
            self.clientRequestId = clientRequestId
            self.requestId = requestId
            self.contentType = contentType
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.FindBlobsByTagsQueryHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.FindBlobsByTagsQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.StageBlockFromUrlHeaders {
    public static var names: [String] {
        ["Content-MD5", "Date", "x-ms-client-request-id", "x-ms-content-crc64", "x-ms-encryption-key-sha256", "x-ms-encryption-scope", "x-ms-request-id", "x-ms-request-server-encrypted"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            contentMd5: values.contentMd5,
            date: values.date,
            clientRequestId: values.clientRequestId,
            contentCrc64: values.contentCrc64,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionScope: values.encryptionScope,
            requestId: values.requestId,
            requestServerEncrypted: values.requestServerEncrypted
        )
    }

    public var values: Values {
        .init(
            contentMd5: contentMd5,
            date: date,
            clientRequestId: clientRequestId,
            contentCrc64: contentCrc64,
            encryptionKeySha256: encryptionKeySha256,
            encryptionScope: encryptionScope,
            requestId: requestId,
            requestServerEncrypted: requestServerEncrypted
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.StageBlockFromUrlHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-server-encrypted")
        public var requestServerEncrypted: Bool?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.AbortCopyFromUrlHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.AbortCopyFromUrlHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders.Values.AccountKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Storage": .storage
            case "BlobStorage": .blobStorage
            case "StorageV2": .storageV2
            case "FileStorage": .fileStorage
            case "BlockBlobStorage": .blockBlobStorage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .storage: "Storage"
        case .blobStorage: "BlobStorage"
        case .storageV2: "StorageV2"
        case .fileStorage: "FileStorage"
        case .blockBlobStorage: "BlockBlobStorage"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders.Values.SkuName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Standard_LRS": .standardLrs
            case "Standard_GRS": .standardGrs
            case "Standard_RAGRS": .standardRagrs
            case "Standard_ZRS": .standardZrs
            case "Premium_LRS": .premiumLrs
            case "Standard_GZRS": .standardGzrs
            case "Premium_ZRS": .premiumZrs
            case "Standard_RAGZRS": .standardRagzrs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standardLrs: "Standard_LRS"
        case .standardGrs: "Standard_GRS"
        case .standardRagrs: "Standard_RAGRS"
        case .standardZrs: "Standard_ZRS"
        case .premiumLrs: "Premium_LRS"
        case .standardGzrs: "Standard_GZRS"
        case .premiumZrs: "Premium_ZRS"
        case .standardRagzrs: "Standard_RAGZRS"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders.Values {
    public enum AccountKind: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case storage
        case blobStorage
        case storageV2
        case fileStorage
        case blockBlobStorage
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders.Values {
    public enum SkuName: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case standardLrs
        case standardGrs
        case standardRagrs
        case standardZrs
        case premiumLrs
        case standardGzrs
        case premiumZrs
        case standardRagzrs
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders {
    public static var names: [String] { ["Date", "x-ms-account-kind", "x-ms-client-request-id", "x-ms-is-hns-enabled", "x-ms-request-id", "x-ms-sku-name"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, accountKind: values.accountKind, clientRequestId: values.clientRequestId, isHnsEnabled: values.isHnsEnabled, requestId: values.requestId, skuName: values.skuName)
    }

    public var values: Values { .init(date: date, accountKind: accountKind, clientRequestId: clientRequestId, isHnsEnabled: isHnsEnabled, requestId: requestId, skuName: skuName) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-account-kind")
        public var accountKind: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders.Values.AccountKind?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-is-hns-enabled")
        public var isHnsEnabled: Bool?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-sku-name")
        public var skuName: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders.Values.SkuName?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accountKind: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders.Values.AccountKind? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isHnsEnabled: Bool? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            skuName: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerBlobHeaders.Values.SkuName? = nil
        ) {
            self.date = date
            self.accountKind = accountKind
            self.clientRequestId = clientRequestId
            self.isHnsEnabled = isHnsEnabled
            self.requestId = requestId
            self.skuName = skuName
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.AcquireLeaseContainerBlobHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-lease-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, eTag: values.eTag, lastModified: values.lastModified, clientRequestId: values.clientRequestId, leaseId: values.leaseId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, clientRequestId: clientRequestId, leaseId: leaseId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.AcquireLeaseContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ReleaseLeaseContainerBlobHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, eTag: values.eTag, lastModified: values.lastModified, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ReleaseLeaseContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.RenewLeaseContainerBlobHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-lease-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, eTag: values.eTag, lastModified: values.lastModified, clientRequestId: values.clientRequestId, leaseId: values.leaseId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, clientRequestId: clientRequestId, leaseId: leaseId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.RenewLeaseContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.UploadPagesHeaders {
    public static var names: [String] {
        [
            "Content-MD5",
            "Date",
            "ETag",
            "Last-Modified",
            "x-ms-blob-sequence-number",
            "x-ms-client-request-id",
            "x-ms-content-crc64",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-scope",
            "x-ms-request-id",
            "x-ms-request-server-encrypted",
            "x-ms-structured-body",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            contentMd5: values.contentMd5,
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            blobSequenceNumber: values.blobSequenceNumber,
            clientRequestId: values.clientRequestId,
            contentCrc64: values.contentCrc64,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionScope: values.encryptionScope,
            requestId: values.requestId,
            requestServerEncrypted: values.requestServerEncrypted,
            structuredBody: values.structuredBody
        )
    }

    public var values: Values {
        .init(
            contentMd5: contentMd5,
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            blobSequenceNumber: blobSequenceNumber,
            clientRequestId: clientRequestId,
            contentCrc64: contentCrc64,
            encryptionKeySha256: encryptionKeySha256,
            encryptionScope: encryptionScope,
            requestId: requestId,
            requestServerEncrypted: requestServerEncrypted,
            structuredBody: structuredBody
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.UploadPagesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-sequence-number")
        public var blobSequenceNumber: Int64?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-server-encrypted")
        public var requestServerEncrypted: Bool?
        @Named("x-ms-structured-body")
        public var structuredBody: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobSequenceNumber: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            structuredBody: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobSequenceNumber = blobSequenceNumber
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.structuredBody = structuredBody
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.DeleteImmutabilityPolicyHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.DeleteImmutabilityPolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ClearPagesHeaders {
    public static var names: [String] { ["Content-MD5", "Date", "ETag", "Last-Modified", "x-ms-blob-sequence-number", "x-ms-client-request-id", "x-ms-content-crc64", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            contentMd5: values.contentMd5,
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            blobSequenceNumber: values.blobSequenceNumber,
            clientRequestId: values.clientRequestId,
            contentCrc64: values.contentCrc64,
            requestId: values.requestId
        )
    }

    public var values: Values {
        .init(
            contentMd5: contentMd5,
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            blobSequenceNumber: blobSequenceNumber,
            clientRequestId: clientRequestId,
            contentCrc64: contentCrc64,
            requestId: requestId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ClearPagesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-sequence-number")
        public var blobSequenceNumber: Int64?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobSequenceNumber: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobSequenceNumber = blobSequenceNumber
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetBlockListHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-blob-content-length", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            blobContentLength: values.blobContentLength,
            clientRequestId: values.clientRequestId,
            requestId: values.requestId
        )
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, blobContentLength: blobContentLength, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetBlockListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-content-length")
        public var blobContentLength: Int64?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobContentLength: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobContentLength = blobContentLength
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.AppendBlockFromUrlHeaders {
    public static var names: [String] {
        [
            "Content-MD5",
            "Date",
            "ETag",
            "Last-Modified",
            "x-ms-blob-append-offset",
            "x-ms-blob-committed-block-count",
            "x-ms-client-request-id",
            "x-ms-content-crc64",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-scope",
            "x-ms-request-id",
            "x-ms-request-server-encrypted",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            contentMd5: values.contentMd5,
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            blobAppendOffset: values.blobAppendOffset,
            blobCommittedBlockCount: values.blobCommittedBlockCount,
            clientRequestId: values.clientRequestId,
            contentCrc64: values.contentCrc64,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionScope: values.encryptionScope,
            requestId: values.requestId,
            requestServerEncrypted: values.requestServerEncrypted
        )
    }

    public var values: Values {
        .init(
            contentMd5: contentMd5,
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            blobAppendOffset: blobAppendOffset,
            blobCommittedBlockCount: blobCommittedBlockCount,
            clientRequestId: clientRequestId,
            contentCrc64: contentCrc64,
            encryptionKeySha256: encryptionKeySha256,
            encryptionScope: encryptionScope,
            requestId: requestId,
            requestServerEncrypted: requestServerEncrypted
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.AppendBlockFromUrlHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-append-offset")
        public var blobAppendOffset: String?
        @Named("x-ms-blob-committed-block-count")
        public var blobCommittedBlockCount: Int32?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-server-encrypted")
        public var requestServerEncrypted: Bool?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobAppendOffset: String? = nil,
            blobCommittedBlockCount: Int32? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobAppendOffset = blobAppendOffset
            self.blobCommittedBlockCount = blobCommittedBlockCount
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.StageBlockHeaders {
    public static var names: [String] {
        [
            "Content-MD5",
            "Date",
            "x-ms-client-request-id",
            "x-ms-content-crc64",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-scope",
            "x-ms-request-id",
            "x-ms-request-server-encrypted",
            "x-ms-structured-body",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            contentMd5: values.contentMd5,
            date: values.date,
            clientRequestId: values.clientRequestId,
            contentCrc64: values.contentCrc64,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionScope: values.encryptionScope,
            requestId: values.requestId,
            requestServerEncrypted: values.requestServerEncrypted,
            structuredBody: values.structuredBody
        )
    }

    public var values: Values {
        .init(
            contentMd5: contentMd5,
            date: date,
            clientRequestId: clientRequestId,
            contentCrc64: contentCrc64,
            encryptionKeySha256: encryptionKeySha256,
            encryptionScope: encryptionScope,
            requestId: requestId,
            requestServerEncrypted: requestServerEncrypted,
            structuredBody: structuredBody
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.StageBlockHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-server-encrypted")
        public var requestServerEncrypted: Bool?
        @Named("x-ms-structured-body")
        public var structuredBody: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            structuredBody: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.structuredBody = structuredBody
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetExpiryHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, eTag: values.eTag, lastModified: values.lastModified, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetExpiryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetImmutabilityPolicyHeaders.Values.ImmutabilityPolicyMode {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetImmutabilityPolicyHeaders.Values {
    public enum ImmutabilityPolicyMode: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case mutable
        case locked
        case unlocked
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetImmutabilityPolicyHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-immutability-policy-mode", "x-ms-immutability-policy-until-date", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            date: values.date,
            clientRequestId: values.clientRequestId,
            immutabilityPolicyMode: values.immutabilityPolicyMode,
            immutabilityPolicyUntilDate: values.immutabilityPolicyUntilDate,
            requestId: values.requestId
        )
    }

    public var values: Values {
        .init(date: date, clientRequestId: clientRequestId, immutabilityPolicyMode: immutabilityPolicyMode, immutabilityPolicyUntilDate: immutabilityPolicyUntilDate, requestId: requestId)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetImmutabilityPolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-immutability-policy-mode")
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts.API.Reply.SetImmutabilityPolicyHeaders.Values.ImmutabilityPolicyMode?
        @Named("x-ms-immutability-policy-until-date")
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts.API.Reply.SetImmutabilityPolicyHeaders.Values.ImmutabilityPolicyMode? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CopyIncrementalHeaders.Values.CopyStatus {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.CopyIncrementalHeaders.Values {
    public enum CopyStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case aborted
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CopyIncrementalHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-copy-id", "x-ms-copy-status", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            clientRequestId: values.clientRequestId,
            copyId: values.copyId,
            copyStatus: values.copyStatus,
            requestId: values.requestId
        )
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, clientRequestId: clientRequestId, copyId: copyId, copyStatus: copyStatus, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CopyIncrementalHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-copy-id")
        public var copyId: String?
        @Named("x-ms-copy-status")
        public var copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.CopyIncrementalHeaders.Values.CopyStatus?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            copyId: String? = nil,
            copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.CopyIncrementalHeaders.Values.CopyStatus? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.copyId = copyId
            self.copyStatus = copyStatus
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ChangeLeaseContainerQueryHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-lease-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, eTag: values.eTag, lastModified: values.lastModified, clientRequestId: values.clientRequestId, leaseId: values.leaseId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, clientRequestId: clientRequestId, leaseId: leaseId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ChangeLeaseContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.AcquireLeaseContainerQueryHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-lease-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, eTag: values.eTag, lastModified: values.lastModified, clientRequestId: values.clientRequestId, leaseId: values.leaseId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, clientRequestId: clientRequestId, leaseId: leaseId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.AcquireLeaseContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ReleaseLeaseContainerQueryHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, eTag: values.eTag, lastModified: values.lastModified, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ReleaseLeaseContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.RenewLeaseContainerQueryHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-lease-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, eTag: values.eTag, lastModified: values.lastModified, clientRequestId: values.clientRequestId, leaseId: values.leaseId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, clientRequestId: clientRequestId, leaseId: leaseId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.RenewLeaseContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-id")
        public var leaseId: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseId: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.leaseId = leaseId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.BreakLeaseContainerQueryHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-lease-time", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, eTag: values.eTag, lastModified: values.lastModified, clientRequestId: values.clientRequestId, leaseTime: values.leaseTime, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, clientRequestId: clientRequestId, leaseTime: leaseTime, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.BreakLeaseContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-time")
        public var leaseTime: Int32?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseTime: Int32? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.leaseTime = leaseTime
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.BreakLeaseContainerBlobHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-lease-time", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, eTag: values.eTag, lastModified: values.lastModified, clientRequestId: values.clientRequestId, leaseTime: values.leaseTime, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, clientRequestId: clientRequestId, leaseTime: leaseTime, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.BreakLeaseContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-lease-time")
        public var leaseTime: Int32?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaseTime: Int32? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.leaseTime = leaseTime
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ListContainersHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ListContainersHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetLegalHoldHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-legal-hold", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, legalHold: values.legalHold, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, legalHold: legalHold, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetLegalHoldHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-legal-hold")
        public var legalHold: Bool?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            legalHold: Bool? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.legalHold = legalHold
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ResizeHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-blob-sequence-number", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            blobSequenceNumber: values.blobSequenceNumber,
            clientRequestId: values.clientRequestId,
            requestId: values.requestId
        )
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, blobSequenceNumber: blobSequenceNumber, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ResizeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-sequence-number")
        public var blobSequenceNumber: Int64?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobSequenceNumber: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobSequenceNumber = blobSequenceNumber
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetSequenceNumberHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-blob-sequence-number", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            blobSequenceNumber: values.blobSequenceNumber,
            clientRequestId: values.clientRequestId,
            requestId: values.requestId
        )
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, blobSequenceNumber: blobSequenceNumber, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetSequenceNumberHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-sequence-number")
        public var blobSequenceNumber: Int64?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobSequenceNumber: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobSequenceNumber = blobSequenceNumber
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetTierHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetTierHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.ArchiveStatus {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.BlobType {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.CopyStatus {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.ImmutabilityPolicyMode {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.LeaseDuration {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.LeaseState {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.LeaseStatus {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.RehydratePriority {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values {
    public enum ArchiveStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case rehydratePendingToHot
        case rehydratePendingToCool
        case rehydratePendingToCold
        case rehydratePendingToSmart
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values {
    public enum BlobType: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case blockBlob
        case pageBlob
        case appendBlob
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values {
    public enum CopyStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case aborted
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values {
    public enum ImmutabilityPolicyMode: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case mutable
        case locked
        case unlocked
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values {
    public enum LeaseDuration: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case infinite
        case fixed
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values {
    public enum LeaseState: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case leased
        case expired
        case breaking
        case broken
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values {
    public enum LeaseStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case unlocked
        case locked
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values {
    public enum RehydratePriority: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case standard
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders {
    public static var names: [String] {
        [
            "Accept-Ranges",
            "Cache-Control",
            "Content-Disposition",
            "Content-Encoding",
            "Content-Language",
            "Content-Length",
            "Content-MD5",
            "Date",
            "ETag",
            "Last-Modified",
            "x-ms-access-tier",
            "x-ms-access-tier-change-time",
            "x-ms-access-tier-inferred",
            "x-ms-archive-status",
            "x-ms-blob-committed-block-count",
            "x-ms-blob-content-encoding",
            "x-ms-blob-content-length",
            "x-ms-blob-content-md5",
            "x-ms-blob-content-type",
            "x-ms-blob-creation-time",
            "x-ms-blob-sealed",
            "x-ms-blob-sequence-number",
            "x-ms-blob-type",
            "x-ms-client-request-id",
            "x-ms-copy-completion-time",
            "x-ms-copy-destination-snapshot",
            "x-ms-copy-id",
            "x-ms-copy-progress",
            "x-ms-copy-source",
            "x-ms-copy-status",
            "x-ms-copy-status-description",
            "x-ms-creation-time",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-scope",
            "x-ms-expiry-time",
            "x-ms-immutability-policy-mode",
            "x-ms-immutability-policy-until-date",
            "x-ms-incremental-copy",
            "x-ms-is-current-version",
            "x-ms-last-access-time",
            "x-ms-lease-duration",
            "x-ms-lease-state",
            "x-ms-lease-status",
            "x-ms-legal-hold",
            "x-ms-or-policy-id",
            "x-ms-rehydrate-priority",
            "x-ms-request-id",
            "x-ms-server-encrypted",
            "x-ms-smart-access-tier",
            "x-ms-tag-count",
            "x-ms-version-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-ms-meta-", "x-ms-or-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            acceptRanges: values.acceptRanges,
            cacheControl: values.cacheControl,
            contentDisposition: values.contentDisposition,
            contentEncoding: values.contentEncoding,
            contentLanguage: values.contentLanguage,
            contentLength: values.contentLength,
            contentMd5: values.contentMd5,
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            accessTier: values.accessTier,
            accessTierChangeTime: values.accessTierChangeTime,
            accessTierInferred: values.accessTierInferred,
            archiveStatus: values.archiveStatus,
            blobCommittedBlockCount: values.blobCommittedBlockCount,
            blobContentEncoding: values.blobContentEncoding,
            blobContentLength: values.blobContentLength,
            blobContentMd5: values.blobContentMd5,
            blobContentType: values.blobContentType,
            blobCreationTime: values.blobCreationTime,
            blobSealed: values.blobSealed,
            blobSequenceNumber: values.blobSequenceNumber,
            blobType: values.blobType,
            clientRequestId: values.clientRequestId,
            copyCompletionTime: values.copyCompletionTime,
            copyDestinationSnapshot: values.copyDestinationSnapshot,
            copyId: values.copyId,
            copyProgress: values.copyProgress,
            copySource: values.copySource,
            copyStatus: values.copyStatus,
            copyStatusDescription: values.copyStatusDescription,
            creationTime: values.creationTime,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionScope: values.encryptionScope,
            expiryTime: values.expiryTime,
            immutabilityPolicyMode: values.immutabilityPolicyMode,
            immutabilityPolicyUntilDate: values.immutabilityPolicyUntilDate,
            incrementalCopy: values.incrementalCopy,
            isCurrentVersion: values.isCurrentVersion,
            lastAccessTime: values.lastAccessTime,
            leaseDuration: values.leaseDuration,
            leaseState: values.leaseState,
            leaseStatus: values.leaseStatus,
            legalHold: values.legalHold,
            orPolicyId: values.orPolicyId,
            rehydratePriority: values.rehydratePriority,
            requestId: values.requestId,
            serverEncrypted: values.serverEncrypted,
            smartAccessTier: values.smartAccessTier,
            tagCount: values.tagCount,
            versionId: values.versionId,
            metadata: prefixed["x-ms-meta-"] ?? [:],
            objectReplication: prefixed["x-ms-or-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            acceptRanges: acceptRanges,
            cacheControl: cacheControl,
            contentDisposition: contentDisposition,
            contentEncoding: contentEncoding,
            contentLanguage: contentLanguage,
            contentLength: contentLength,
            contentMd5: contentMd5,
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            accessTier: accessTier,
            accessTierChangeTime: accessTierChangeTime,
            accessTierInferred: accessTierInferred,
            archiveStatus: archiveStatus,
            blobCommittedBlockCount: blobCommittedBlockCount,
            blobContentEncoding: blobContentEncoding,
            blobContentLength: blobContentLength,
            blobContentMd5: blobContentMd5,
            blobContentType: blobContentType,
            blobCreationTime: blobCreationTime,
            blobSealed: blobSealed,
            blobSequenceNumber: blobSequenceNumber,
            blobType: blobType,
            clientRequestId: clientRequestId,
            copyCompletionTime: copyCompletionTime,
            copyDestinationSnapshot: copyDestinationSnapshot,
            copyId: copyId,
            copyProgress: copyProgress,
            copySource: copySource,
            copyStatus: copyStatus,
            copyStatusDescription: copyStatusDescription,
            creationTime: creationTime,
            encryptionKeySha256: encryptionKeySha256,
            encryptionScope: encryptionScope,
            expiryTime: expiryTime,
            immutabilityPolicyMode: immutabilityPolicyMode,
            immutabilityPolicyUntilDate: immutabilityPolicyUntilDate,
            incrementalCopy: incrementalCopy,
            isCurrentVersion: isCurrentVersion,
            lastAccessTime: lastAccessTime,
            leaseDuration: leaseDuration,
            leaseState: leaseState,
            leaseStatus: leaseStatus,
            legalHold: legalHold,
            orPolicyId: orPolicyId,
            rehydratePriority: rehydratePriority,
            requestId: requestId,
            serverEncrypted: serverEncrypted,
            smartAccessTier: smartAccessTier,
            tagCount: tagCount,
            versionId: versionId
        )
    }

    public var prefixed: [String: [String: String]] { ["x-ms-meta-": metadata, "x-ms-or-": objectReplication] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Ranges")
        public var acceptRanges: String?
        @Named("Cache-Control")
        public var cacheControl: String?
        @Named("Content-Disposition")
        public var contentDisposition: String?
        @Named("Content-Encoding")
        public var contentEncoding: String?
        @Named("Content-Language")
        public var contentLanguage: String?
        @Named("Content-Length")
        public var contentLength: Int64?
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-access-tier")
        public var accessTier: String?
        @Named("x-ms-access-tier-change-time")
        public var accessTierChangeTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-access-tier-inferred")
        public var accessTierInferred: Bool?
        @Named("x-ms-archive-status")
        public var archiveStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.ArchiveStatus?
        @Named("x-ms-blob-committed-block-count")
        public var blobCommittedBlockCount: Int32?
        @Named("x-ms-blob-content-encoding")
        public var blobContentEncoding: String?
        @Named("x-ms-blob-content-length")
        public var blobContentLength: Int64?
        @Named("x-ms-blob-content-md5")
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-blob-content-type")
        public var blobContentType: String?
        @Named("x-ms-blob-creation-time")
        public var blobCreationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-sealed")
        public var blobSealed: Bool?
        @Named("x-ms-blob-sequence-number")
        public var blobSequenceNumber: Int64?
        @Named("x-ms-blob-type")
        public var blobType: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.BlobType?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-copy-completion-time")
        public var copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-copy-destination-snapshot")
        public var copyDestinationSnapshot: String?
        @Named("x-ms-copy-id")
        public var copyId: String?
        @Named("x-ms-copy-progress")
        public var copyProgress: String?
        @Named("x-ms-copy-source")
        public var copySource: String?
        @Named("x-ms-copy-status")
        public var copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.CopyStatus?
        @Named("x-ms-copy-status-description")
        public var copyStatusDescription: String?
        @Named("x-ms-creation-time")
        public var creationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-expiry-time")
        public var expiryTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-immutability-policy-mode")
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.ImmutabilityPolicyMode?
        @Named("x-ms-immutability-policy-until-date")
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-incremental-copy")
        public var incrementalCopy: Bool?
        @Named("x-ms-is-current-version")
        public var isCurrentVersion: Bool?
        @Named("x-ms-last-access-time")
        public var lastAccessTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-lease-duration")
        public var leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.LeaseDuration?
        @Named("x-ms-lease-state")
        public var leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.LeaseState?
        @Named("x-ms-lease-status")
        public var leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.LeaseStatus?
        @Named("x-ms-legal-hold")
        public var legalHold: Bool?
        @Named("x-ms-or-policy-id")
        public var orPolicyId: String?
        @Named("x-ms-rehydrate-priority")
        public var rehydratePriority: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.RehydratePriority?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-server-encrypted")
        public var serverEncrypted: Bool?
        @Named("x-ms-smart-access-tier")
        public var smartAccessTier: String?
        @Named("x-ms-tag-count")
        public var tagCount: Int64?
        @Named("x-ms-version-id")
        public var versionId: String?

        @inline(never)
        public init(
            acceptRanges: String? = nil,
            cacheControl: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentLength: Int64? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accessTier: String? = nil,
            accessTierChangeTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accessTierInferred: Bool? = nil,
            archiveStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.ArchiveStatus? = nil,
            blobCommittedBlockCount: Int32? = nil,
            blobContentEncoding: String? = nil,
            blobContentLength: Int64? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobContentType: String? = nil,
            blobCreationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobSealed: Bool? = nil,
            blobSequenceNumber: Int64? = nil,
            blobType: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.BlobType? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            copyDestinationSnapshot: String? = nil,
            copyId: String? = nil,
            copyProgress: String? = nil,
            copySource: String? = nil,
            copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.CopyStatus? = nil,
            copyStatusDescription: String? = nil,
            creationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            expiryTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.ImmutabilityPolicyMode? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            incrementalCopy: Bool? = nil,
            isCurrentVersion: Bool? = nil,
            lastAccessTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.LeaseDuration? = nil,
            leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.LeaseState? = nil,
            leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.LeaseStatus? = nil,
            legalHold: Bool? = nil,
            orPolicyId: String? = nil,
            rehydratePriority: MicrosoftAzureStorageBlobContracts.API.Reply.GetLayoutHeaders.Values.RehydratePriority? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            serverEncrypted: Bool? = nil,
            smartAccessTier: String? = nil,
            tagCount: Int64? = nil,
            versionId: String? = nil
        ) {
            self.acceptRanges = acceptRanges
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentLength = contentLength
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.accessTier = accessTier
            self.accessTierChangeTime = accessTierChangeTime
            self.accessTierInferred = accessTierInferred
            self.archiveStatus = archiveStatus
            self.blobCommittedBlockCount = blobCommittedBlockCount
            self.blobContentEncoding = blobContentEncoding
            self.blobContentLength = blobContentLength
            self.blobContentMd5 = blobContentMd5
            self.blobContentType = blobContentType
            self.blobCreationTime = blobCreationTime
            self.blobSealed = blobSealed
            self.blobSequenceNumber = blobSequenceNumber
            self.blobType = blobType
            self.clientRequestId = clientRequestId
            self.copyCompletionTime = copyCompletionTime
            self.copyDestinationSnapshot = copyDestinationSnapshot
            self.copyId = copyId
            self.copyProgress = copyProgress
            self.copySource = copySource
            self.copyStatus = copyStatus
            self.copyStatusDescription = copyStatusDescription
            self.creationTime = creationTime
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.expiryTime = expiryTime
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.incrementalCopy = incrementalCopy
            self.isCurrentVersion = isCurrentVersion
            self.lastAccessTime = lastAccessTime
            self.leaseDuration = leaseDuration
            self.leaseState = leaseState
            self.leaseStatus = leaseStatus
            self.legalHold = legalHold
            self.orPolicyId = orPolicyId
            self.rehydratePriority = rehydratePriority
            self.requestId = requestId
            self.serverEncrypted = serverEncrypted
            self.smartAccessTier = smartAccessTier
            self.tagCount = tagCount
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPageRangesHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-blob-content-length", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            blobContentLength: values.blobContentLength,
            clientRequestId: values.clientRequestId,
            requestId: values.requestId
        )
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, blobContentLength: blobContentLength, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPageRangesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-content-length")
        public var blobContentLength: Int64?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobContentLength: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobContentLength = blobContentLength
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.AppendBlockHeaders {
    public static var names: [String] {
        [
            "Content-MD5",
            "Date",
            "ETag",
            "Last-Modified",
            "x-ms-blob-append-offset",
            "x-ms-blob-committed-block-count",
            "x-ms-client-request-id",
            "x-ms-content-crc64",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-scope",
            "x-ms-request-id",
            "x-ms-request-server-encrypted",
            "x-ms-structured-body",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            contentMd5: values.contentMd5,
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            blobAppendOffset: values.blobAppendOffset,
            blobCommittedBlockCount: values.blobCommittedBlockCount,
            clientRequestId: values.clientRequestId,
            contentCrc64: values.contentCrc64,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionScope: values.encryptionScope,
            requestId: values.requestId,
            requestServerEncrypted: values.requestServerEncrypted,
            structuredBody: values.structuredBody
        )
    }

    public var values: Values {
        .init(
            contentMd5: contentMd5,
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            blobAppendOffset: blobAppendOffset,
            blobCommittedBlockCount: blobCommittedBlockCount,
            clientRequestId: clientRequestId,
            contentCrc64: contentCrc64,
            encryptionKeySha256: encryptionKeySha256,
            encryptionScope: encryptionScope,
            requestId: requestId,
            requestServerEncrypted: requestServerEncrypted,
            structuredBody: structuredBody
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.AppendBlockHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-append-offset")
        public var blobAppendOffset: String?
        @Named("x-ms-blob-committed-block-count")
        public var blobCommittedBlockCount: Int32?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-server-encrypted")
        public var requestServerEncrypted: Bool?
        @Named("x-ms-structured-body")
        public var structuredBody: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobAppendOffset: String? = nil,
            blobCommittedBlockCount: Int32? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            structuredBody: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobAppendOffset = blobAppendOffset
            self.blobCommittedBlockCount = blobCommittedBlockCount
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.structuredBody = structuredBody
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CommitBlockListHeaders {
    public static var names: [String] {
        [
            "Content-MD5",
            "Date",
            "ETag",
            "Last-Modified",
            "x-ms-client-request-id",
            "x-ms-content-crc64",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-scope",
            "x-ms-request-id",
            "x-ms-request-server-encrypted",
            "x-ms-version-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            contentMd5: values.contentMd5,
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            clientRequestId: values.clientRequestId,
            contentCrc64: values.contentCrc64,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionScope: values.encryptionScope,
            requestId: values.requestId,
            requestServerEncrypted: values.requestServerEncrypted,
            versionId: values.versionId
        )
    }

    public var values: Values {
        .init(
            contentMd5: contentMd5,
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            clientRequestId: clientRequestId,
            contentCrc64: contentCrc64,
            encryptionKeySha256: encryptionKeySha256,
            encryptionScope: encryptionScope,
            requestId: requestId,
            requestServerEncrypted: requestServerEncrypted,
            versionId: versionId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CommitBlockListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-server-encrypted")
        public var requestServerEncrypted: Bool?
        @Named("x-ms-version-id")
        public var versionId: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            versionId: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetMetadataContainerBlobHeaders {
    public static var names: [String] {
        ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-encryption-key-sha256", "x-ms-encryption-scope", "x-ms-request-id", "x-ms-request-server-encrypted", "x-ms-version-id"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            clientRequestId: values.clientRequestId,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionScope: values.encryptionScope,
            requestId: values.requestId,
            requestServerEncrypted: values.requestServerEncrypted,
            versionId: values.versionId
        )
    }

    public var values: Values {
        .init(
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            clientRequestId: clientRequestId,
            encryptionKeySha256: encryptionKeySha256,
            encryptionScope: encryptionScope,
            requestId: requestId,
            requestServerEncrypted: requestServerEncrypted,
            versionId: versionId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetMetadataContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-server-encrypted")
        public var requestServerEncrypted: Bool?
        @Named("x-ms-version-id")
        public var versionId: String?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            versionId: String? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.BlobType {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.CopyStatus {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.LeaseDuration {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.LeaseState {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.LeaseStatus {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values {
    public enum BlobType: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case blockBlob
        case pageBlob
        case appendBlob
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values {
    public enum CopyStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case aborted
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values {
    public enum LeaseDuration: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case infinite
        case fixed
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values {
    public enum LeaseState: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case leased
        case expired
        case breaking
        case broken
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values {
    public enum LeaseStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case unlocked
        case locked
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders {
    public static var names: [String] {
        [
            "Accept-Ranges",
            "Cache-Control",
            "Content-Disposition",
            "Content-Encoding",
            "Content-Language",
            "Content-Length",
            "Content-MD5",
            "Content-Range",
            "Date",
            "ETag",
            "Last-Modified",
            "x-ms-blob-committed-block-count",
            "x-ms-blob-content-md5",
            "x-ms-blob-sequence-number",
            "x-ms-blob-type",
            "x-ms-client-request-id",
            "x-ms-content-crc64",
            "x-ms-copy-completion-time",
            "x-ms-copy-id",
            "x-ms-copy-progress",
            "x-ms-copy-source",
            "x-ms-copy-status",
            "x-ms-copy-status-description",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-scope",
            "x-ms-lease-duration",
            "x-ms-lease-state",
            "x-ms-lease-status",
            "x-ms-request-id",
            "x-ms-server-encrypted",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-ms-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            acceptRanges: values.acceptRanges,
            cacheControl: values.cacheControl,
            contentDisposition: values.contentDisposition,
            contentEncoding: values.contentEncoding,
            contentLanguage: values.contentLanguage,
            contentLength: values.contentLength,
            contentMd5: values.contentMd5,
            contentRange: values.contentRange,
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            blobCommittedBlockCount: values.blobCommittedBlockCount,
            blobContentMd5: values.blobContentMd5,
            blobSequenceNumber: values.blobSequenceNumber,
            blobType: values.blobType,
            clientRequestId: values.clientRequestId,
            contentCrc64: values.contentCrc64,
            copyCompletionTime: values.copyCompletionTime,
            copyId: values.copyId,
            copyProgress: values.copyProgress,
            copySource: values.copySource,
            copyStatus: values.copyStatus,
            copyStatusDescription: values.copyStatusDescription,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionScope: values.encryptionScope,
            leaseDuration: values.leaseDuration,
            leaseState: values.leaseState,
            leaseStatus: values.leaseStatus,
            requestId: values.requestId,
            serverEncrypted: values.serverEncrypted,
            metadata: prefixed["x-ms-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            acceptRanges: acceptRanges,
            cacheControl: cacheControl,
            contentDisposition: contentDisposition,
            contentEncoding: contentEncoding,
            contentLanguage: contentLanguage,
            contentLength: contentLength,
            contentMd5: contentMd5,
            contentRange: contentRange,
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            blobCommittedBlockCount: blobCommittedBlockCount,
            blobContentMd5: blobContentMd5,
            blobSequenceNumber: blobSequenceNumber,
            blobType: blobType,
            clientRequestId: clientRequestId,
            contentCrc64: contentCrc64,
            copyCompletionTime: copyCompletionTime,
            copyId: copyId,
            copyProgress: copyProgress,
            copySource: copySource,
            copyStatus: copyStatus,
            copyStatusDescription: copyStatusDescription,
            encryptionKeySha256: encryptionKeySha256,
            encryptionScope: encryptionScope,
            leaseDuration: leaseDuration,
            leaseState: leaseState,
            leaseStatus: leaseStatus,
            requestId: requestId,
            serverEncrypted: serverEncrypted
        )
    }

    public var prefixed: [String: [String: String]] { ["x-ms-meta-": metadata] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Ranges")
        public var acceptRanges: String?
        @Named("Cache-Control")
        public var cacheControl: String?
        @Named("Content-Disposition")
        public var contentDisposition: String?
        @Named("Content-Encoding")
        public var contentEncoding: String?
        @Named("Content-Language")
        public var contentLanguage: String?
        @Named("Content-Length")
        public var contentLength: Int64?
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Content-Range")
        public var contentRange: String?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-committed-block-count")
        public var blobCommittedBlockCount: Int32?
        @Named("x-ms-blob-content-md5")
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-blob-sequence-number")
        public var blobSequenceNumber: Int64?
        @Named("x-ms-blob-type")
        public var blobType: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.BlobType?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-copy-completion-time")
        public var copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-copy-id")
        public var copyId: String?
        @Named("x-ms-copy-progress")
        public var copyProgress: String?
        @Named("x-ms-copy-source")
        public var copySource: String?
        @Named("x-ms-copy-status")
        public var copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.CopyStatus?
        @Named("x-ms-copy-status-description")
        public var copyStatusDescription: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-lease-duration")
        public var leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.LeaseDuration?
        @Named("x-ms-lease-state")
        public var leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.LeaseState?
        @Named("x-ms-lease-status")
        public var leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.LeaseStatus?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-server-encrypted")
        public var serverEncrypted: Bool?

        public init(
            acceptRanges: String? = nil,
            cacheControl: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentLength: Int64? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentRange: String? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobCommittedBlockCount: Int32? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobSequenceNumber: Int64? = nil,
            blobType: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.BlobType? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            copyId: String? = nil,
            copyProgress: String? = nil,
            copySource: String? = nil,
            copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.CopyStatus? = nil,
            copyStatusDescription: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.LeaseDuration? = nil,
            leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.LeaseState? = nil,
            leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.QueryHeaders.Values.LeaseStatus? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            serverEncrypted: Bool? = nil
        ) {
            self.acceptRanges = acceptRanges
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentLength = contentLength
            self.contentMd5 = contentMd5
            self.contentRange = contentRange
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobCommittedBlockCount = blobCommittedBlockCount
            self.blobContentMd5 = blobContentMd5
            self.blobSequenceNumber = blobSequenceNumber
            self.blobType = blobType
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.copyCompletionTime = copyCompletionTime
            self.copyId = copyId
            self.copyProgress = copyProgress
            self.copySource = copySource
            self.copyStatus = copyStatus
            self.copyStatusDescription = copyStatusDescription
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.leaseDuration = leaseDuration
            self.leaseState = leaseState
            self.leaseStatus = leaseStatus
            self.requestId = requestId
            self.serverEncrypted = serverEncrypted
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetPropertiesContainerHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-blob-sequence-number", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            blobSequenceNumber: values.blobSequenceNumber,
            clientRequestId: values.clientRequestId,
            requestId: values.requestId
        )
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, blobSequenceNumber: blobSequenceNumber, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetPropertiesContainerHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-sequence-number")
        public var blobSequenceNumber: Int64?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobSequenceNumber: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobSequenceNumber = blobSequenceNumber
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SealHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-blob-sealed", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, eTag: values.eTag, lastModified: values.lastModified, blobSealed: values.blobSealed, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, blobSealed: blobSealed, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SealHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-sealed")
        public var blobSealed: Bool?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobSealed: Bool? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobSealed = blobSealed
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPageRangesDiffHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-blob-content-length", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            blobContentLength: values.blobContentLength,
            clientRequestId: values.clientRequestId,
            requestId: values.requestId
        )
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, blobContentLength: blobContentLength, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPageRangesDiffHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-content-length")
        public var blobContentLength: Int64?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobContentLength: Int64? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobContentLength = blobContentLength
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CreateSnapshotHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-request-id", "x-ms-request-server-encrypted", "x-ms-snapshot", "x-ms-version-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            clientRequestId: values.clientRequestId,
            requestId: values.requestId,
            requestServerEncrypted: values.requestServerEncrypted,
            snapshot: values.snapshot,
            versionId: values.versionId
        )
    }

    public var values: Values {
        .init(
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            clientRequestId: clientRequestId,
            requestId: requestId,
            requestServerEncrypted: requestServerEncrypted,
            snapshot: snapshot,
            versionId: versionId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CreateSnapshotHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-server-encrypted")
        public var requestServerEncrypted: Bool?
        @Named("x-ms-snapshot")
        public var snapshot: String?
        @Named("x-ms-version-id")
        public var versionId: String?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            snapshot: String? = nil,
            versionId: String? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.snapshot = snapshot
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetTagsHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetTagsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.UndeleteHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.UndeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders.Values.AccountKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Storage": .storage
            case "BlobStorage": .blobStorage
            case "StorageV2": .storageV2
            case "FileStorage": .fileStorage
            case "BlockBlobStorage": .blockBlobStorage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .storage: "Storage"
        case .blobStorage: "BlobStorage"
        case .storageV2: "StorageV2"
        case .fileStorage: "FileStorage"
        case .blockBlobStorage: "BlockBlobStorage"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders.Values.SkuName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Standard_LRS": .standardLrs
            case "Standard_GRS": .standardGrs
            case "Standard_RAGRS": .standardRagrs
            case "Standard_ZRS": .standardZrs
            case "Premium_LRS": .premiumLrs
            case "Standard_GZRS": .standardGzrs
            case "Premium_ZRS": .premiumZrs
            case "Standard_RAGZRS": .standardRagzrs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standardLrs: "Standard_LRS"
        case .standardGrs: "Standard_GRS"
        case .standardRagrs: "Standard_RAGRS"
        case .standardZrs: "Standard_ZRS"
        case .premiumLrs: "Premium_LRS"
        case .standardGzrs: "Standard_GZRS"
        case .premiumZrs: "Premium_ZRS"
        case .standardRagzrs: "Standard_RAGZRS"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders.Values {
    public enum AccountKind: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case storage
        case blobStorage
        case storageV2
        case fileStorage
        case blockBlobStorage
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders.Values {
    public enum SkuName: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case standardLrs
        case standardGrs
        case standardRagrs
        case standardZrs
        case premiumLrs
        case standardGzrs
        case premiumZrs
        case standardRagzrs
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders {
    public static var names: [String] { ["Date", "x-ms-account-kind", "x-ms-client-request-id", "x-ms-is-hns-enabled", "x-ms-request-id", "x-ms-sku-name"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, accountKind: values.accountKind, clientRequestId: values.clientRequestId, isHnsEnabled: values.isHnsEnabled, requestId: values.requestId, skuName: values.skuName)
    }

    public var values: Values { .init(date: date, accountKind: accountKind, clientRequestId: clientRequestId, isHnsEnabled: isHnsEnabled, requestId: requestId, skuName: skuName) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-account-kind")
        public var accountKind: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders.Values.AccountKind?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-is-hns-enabled")
        public var isHnsEnabled: Bool?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-sku-name")
        public var skuName: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders.Values.SkuName?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accountKind: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders.Values.AccountKind? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isHnsEnabled: Bool? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            skuName: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders.Values.SkuName? = nil
        ) {
            self.date = date
            self.accountKind = accountKind
            self.clientRequestId = clientRequestId
            self.isHnsEnabled = isHnsEnabled
            self.requestId = requestId
            self.skuName = skuName
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetTagsHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetTagsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsByHierarchyArrowHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsByHierarchyArrowHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.RenameHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.RenameHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.DeleteContainerQueryHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.DeleteContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsArrowHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsArrowHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetAccessPolicyHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, eTag: values.eTag, lastModified: values.lastModified, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetAccessPolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SubmitBatchContainerHeaders {
    public static var names: [String] { ["x-ms-request-id", "Content-Type"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId, contentType: values.contentType)
    }

    public var values: Values { .init(requestId: requestId, contentType: contentType) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SubmitBatchContainerHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Content-Type")
        public var contentType: String?

        public init(requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, contentType: String? = nil) {
            self.requestId = requestId
            self.contentType = contentType
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.FindBlobsByTagsContainerHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.FindBlobsByTagsContainerHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsByHierarchyHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsByHierarchyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccessPolicyHeaders.Values.BlobPublicAccess {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccessPolicyHeaders.Values {
    public enum BlobPublicAccess: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case blob
        case container
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccessPolicyHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-blob-public-access", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            blobPublicAccess: values.blobPublicAccess,
            clientRequestId: values.clientRequestId,
            requestId: values.requestId
        )
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, blobPublicAccess: blobPublicAccess, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccessPolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-public-access")
        public var blobPublicAccess: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccessPolicyHeaders.Values.BlobPublicAccess?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobPublicAccess: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccessPolicyHeaders.Values.BlobPublicAccess? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobPublicAccess = blobPublicAccess
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders.Values.AccountKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Storage": .storage
            case "BlobStorage": .blobStorage
            case "StorageV2": .storageV2
            case "FileStorage": .fileStorage
            case "BlockBlobStorage": .blockBlobStorage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .storage: "Storage"
        case .blobStorage: "BlobStorage"
        case .storageV2: "StorageV2"
        case .fileStorage: "FileStorage"
        case .blockBlobStorage: "BlockBlobStorage"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders.Values.SkuName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Standard_LRS": .standardLrs
            case "Standard_GRS": .standardGrs
            case "Standard_RAGRS": .standardRagrs
            case "Standard_ZRS": .standardZrs
            case "Premium_LRS": .premiumLrs
            case "Standard_GZRS": .standardGzrs
            case "Premium_ZRS": .premiumZrs
            case "Standard_RAGZRS": .standardRagzrs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standardLrs: "Standard_LRS"
        case .standardGrs: "Standard_GRS"
        case .standardRagrs: "Standard_RAGRS"
        case .standardZrs: "Standard_ZRS"
        case .premiumLrs: "Premium_LRS"
        case .standardGzrs: "Standard_GZRS"
        case .premiumZrs: "Premium_ZRS"
        case .standardRagzrs: "Standard_RAGZRS"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders.Values {
    public enum AccountKind: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case storage
        case blobStorage
        case storageV2
        case fileStorage
        case blockBlobStorage
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders.Values {
    public enum SkuName: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case standardLrs
        case standardGrs
        case standardRagrs
        case standardZrs
        case premiumLrs
        case standardGzrs
        case premiumZrs
        case standardRagzrs
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders {
    public static var names: [String] { ["Date", "x-ms-account-kind", "x-ms-client-request-id", "x-ms-is-hns-enabled", "x-ms-request-id", "x-ms-sku-name"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, accountKind: values.accountKind, clientRequestId: values.clientRequestId, isHnsEnabled: values.isHnsEnabled, requestId: values.requestId, skuName: values.skuName)
    }

    public var values: Values { .init(date: date, accountKind: accountKind, clientRequestId: clientRequestId, isHnsEnabled: isHnsEnabled, requestId: requestId, skuName: skuName) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-account-kind")
        public var accountKind: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders.Values.AccountKind?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-is-hns-enabled")
        public var isHnsEnabled: Bool?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-sku-name")
        public var skuName: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders.Values.SkuName?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accountKind: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders.Values.AccountKind? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isHnsEnabled: Bool? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            skuName: MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders.Values.SkuName? = nil
        ) {
            self.date = date
            self.accountKind = accountKind
            self.clientRequestId = clientRequestId
            self.isHnsEnabled = isHnsEnabled
            self.requestId = requestId
            self.skuName = skuName
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetMetadataContainerQueryHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, eTag: values.eTag, lastModified: values.lastModified, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetMetadataContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.RestoreHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.RestoreHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CreateSessionHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CreateSessionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CreateHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, eTag: values.eTag, lastModified: values.lastModified, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, eTag: eTag, lastModified: lastModified, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesQueryHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetPropertiesQueryHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.SetPropertiesQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetStatisticsHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetStatisticsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetUserDelegationKeyHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetUserDelegationKeyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.BlobPublicAccess {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.LeaseDuration {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.LeaseState {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.LeaseStatus {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values {
    public enum BlobPublicAccess: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case blob
        case container
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values {
    public enum LeaseDuration: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case infinite
        case fixed
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values {
    public enum LeaseState: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case leased
        case expired
        case breaking
        case broken
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values {
    public enum LeaseStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case unlocked
        case locked
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders {
    public static var names: [String] {
        [
            "Date",
            "ETag",
            "Last-Modified",
            "x-ms-blob-public-access",
            "x-ms-client-request-id",
            "x-ms-default-encryption-scope",
            "x-ms-deny-encryption-scope-override",
            "x-ms-has-immutability-policy",
            "x-ms-has-legal-hold",
            "x-ms-immutable-storage-with-versioning-enabled",
            "x-ms-lease-duration",
            "x-ms-lease-state",
            "x-ms-lease-status",
            "x-ms-request-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-ms-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            blobPublicAccess: values.blobPublicAccess,
            clientRequestId: values.clientRequestId,
            defaultEncryptionScope: values.defaultEncryptionScope,
            denyEncryptionScopeOverride: values.denyEncryptionScopeOverride,
            hasImmutabilityPolicy: values.hasImmutabilityPolicy,
            hasLegalHold: values.hasLegalHold,
            immutableStorageWithVersioningEnabled: values.immutableStorageWithVersioningEnabled,
            leaseDuration: values.leaseDuration,
            leaseState: values.leaseState,
            leaseStatus: values.leaseStatus,
            requestId: values.requestId,
            metadata: prefixed["x-ms-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            blobPublicAccess: blobPublicAccess,
            clientRequestId: clientRequestId,
            defaultEncryptionScope: defaultEncryptionScope,
            denyEncryptionScopeOverride: denyEncryptionScopeOverride,
            hasImmutabilityPolicy: hasImmutabilityPolicy,
            hasLegalHold: hasLegalHold,
            immutableStorageWithVersioningEnabled: immutableStorageWithVersioningEnabled,
            leaseDuration: leaseDuration,
            leaseState: leaseState,
            leaseStatus: leaseStatus,
            requestId: requestId
        )
    }

    public var prefixed: [String: [String: String]] { ["x-ms-meta-": metadata] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-blob-public-access")
        public var blobPublicAccess: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.BlobPublicAccess?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-default-encryption-scope")
        public var defaultEncryptionScope: String?
        @Named("x-ms-deny-encryption-scope-override")
        public var denyEncryptionScopeOverride: Bool?
        @Named("x-ms-has-immutability-policy")
        public var hasImmutabilityPolicy: Bool?
        @Named("x-ms-has-legal-hold")
        public var hasLegalHold: Bool?
        @Named("x-ms-immutable-storage-with-versioning-enabled")
        public var immutableStorageWithVersioningEnabled: Bool?
        @Named("x-ms-lease-duration")
        public var leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.LeaseDuration?
        @Named("x-ms-lease-state")
        public var leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.LeaseState?
        @Named("x-ms-lease-status")
        public var leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.LeaseStatus?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            blobPublicAccess: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.BlobPublicAccess? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            defaultEncryptionScope: String? = nil,
            denyEncryptionScopeOverride: Bool? = nil,
            hasImmutabilityPolicy: Bool? = nil,
            hasLegalHold: Bool? = nil,
            immutableStorageWithVersioningEnabled: Bool? = nil,
            leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.LeaseDuration? = nil,
            leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.LeaseState? = nil,
            leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders.Values.LeaseStatus? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.blobPublicAccess = blobPublicAccess
            self.clientRequestId = clientRequestId
            self.defaultEncryptionScope = defaultEncryptionScope
            self.denyEncryptionScopeOverride = denyEncryptionScopeOverride
            self.hasImmutabilityPolicy = hasImmutabilityPolicy
            self.hasLegalHold = hasLegalHold
            self.immutableStorageWithVersioningEnabled = immutableStorageWithVersioningEnabled
            self.leaseDuration = leaseDuration
            self.leaseState = leaseState
            self.leaseStatus = leaseStatus
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.BlobType {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.CopyStatus {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.ImmutabilityPolicyMode {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.LeaseDuration {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.LeaseState {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.LeaseStatus {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values {
    public enum BlobType: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case blockBlob
        case pageBlob
        case appendBlob
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values {
    public enum CopyStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case aborted
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values {
    public enum ImmutabilityPolicyMode: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case mutable
        case locked
        case unlocked
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values {
    public enum LeaseDuration: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case infinite
        case fixed
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values {
    public enum LeaseState: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case leased
        case expired
        case breaking
        case broken
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values {
    public enum LeaseStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case unlocked
        case locked
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders {
    public static var names: [String] {
        [
            "Accept-Ranges",
            "Cache-Control",
            "Content-Disposition",
            "Content-Encoding",
            "Content-Language",
            "Content-Length",
            "Content-MD5",
            "Content-Range",
            "Date",
            "ETag",
            "Last-Modified",
            "x-ms-access-tier",
            "x-ms-access-tier-change-time",
            "x-ms-access-tier-inferred",
            "x-ms-blob-committed-block-count",
            "x-ms-blob-content-md5",
            "x-ms-blob-sealed",
            "x-ms-blob-sequence-number",
            "x-ms-blob-type",
            "x-ms-client-request-id",
            "x-ms-content-crc64",
            "x-ms-copy-completion-time",
            "x-ms-copy-id",
            "x-ms-copy-progress",
            "x-ms-copy-source",
            "x-ms-copy-status",
            "x-ms-copy-status-description",
            "x-ms-creation-time",
            "x-ms-download-hint",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-scope",
            "x-ms-immutability-policy-mode",
            "x-ms-immutability-policy-until-date",
            "x-ms-is-current-version",
            "x-ms-last-access-time",
            "x-ms-lease-duration",
            "x-ms-lease-state",
            "x-ms-lease-status",
            "x-ms-legal-hold",
            "x-ms-or-policy-id",
            "x-ms-request-id",
            "x-ms-server-encrypted",
            "x-ms-smart-access-tier",
            "x-ms-structured-body",
            "x-ms-structured-content-length",
            "x-ms-tag-count",
            "x-ms-version-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-ms-meta-", "x-ms-or-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            acceptRanges: values.acceptRanges,
            cacheControl: values.cacheControl,
            contentDisposition: values.contentDisposition,
            contentEncoding: values.contentEncoding,
            contentLanguage: values.contentLanguage,
            contentLength: values.contentLength,
            contentMd5: values.contentMd5,
            contentRange: values.contentRange,
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            accessTier: values.accessTier,
            accessTierChangeTime: values.accessTierChangeTime,
            accessTierInferred: values.accessTierInferred,
            blobCommittedBlockCount: values.blobCommittedBlockCount,
            blobContentMd5: values.blobContentMd5,
            blobSealed: values.blobSealed,
            blobSequenceNumber: values.blobSequenceNumber,
            blobType: values.blobType,
            clientRequestId: values.clientRequestId,
            contentCrc64: values.contentCrc64,
            copyCompletionTime: values.copyCompletionTime,
            copyId: values.copyId,
            copyProgress: values.copyProgress,
            copySource: values.copySource,
            copyStatus: values.copyStatus,
            copyStatusDescription: values.copyStatusDescription,
            creationTime: values.creationTime,
            downloadHint: values.downloadHint,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionScope: values.encryptionScope,
            immutabilityPolicyMode: values.immutabilityPolicyMode,
            immutabilityPolicyUntilDate: values.immutabilityPolicyUntilDate,
            isCurrentVersion: values.isCurrentVersion,
            lastAccessTime: values.lastAccessTime,
            leaseDuration: values.leaseDuration,
            leaseState: values.leaseState,
            leaseStatus: values.leaseStatus,
            legalHold: values.legalHold,
            orPolicyId: values.orPolicyId,
            requestId: values.requestId,
            serverEncrypted: values.serverEncrypted,
            smartAccessTier: values.smartAccessTier,
            structuredBody: values.structuredBody,
            structuredContentLength: values.structuredContentLength,
            tagCount: values.tagCount,
            versionId: values.versionId,
            metadata: prefixed["x-ms-meta-"] ?? [:],
            objectReplication: prefixed["x-ms-or-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            acceptRanges: acceptRanges,
            cacheControl: cacheControl,
            contentDisposition: contentDisposition,
            contentEncoding: contentEncoding,
            contentLanguage: contentLanguage,
            contentLength: contentLength,
            contentMd5: contentMd5,
            contentRange: contentRange,
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            accessTier: accessTier,
            accessTierChangeTime: accessTierChangeTime,
            accessTierInferred: accessTierInferred,
            blobCommittedBlockCount: blobCommittedBlockCount,
            blobContentMd5: blobContentMd5,
            blobSealed: blobSealed,
            blobSequenceNumber: blobSequenceNumber,
            blobType: blobType,
            clientRequestId: clientRequestId,
            contentCrc64: contentCrc64,
            copyCompletionTime: copyCompletionTime,
            copyId: copyId,
            copyProgress: copyProgress,
            copySource: copySource,
            copyStatus: copyStatus,
            copyStatusDescription: copyStatusDescription,
            creationTime: creationTime,
            downloadHint: downloadHint,
            encryptionKeySha256: encryptionKeySha256,
            encryptionScope: encryptionScope,
            immutabilityPolicyMode: immutabilityPolicyMode,
            immutabilityPolicyUntilDate: immutabilityPolicyUntilDate,
            isCurrentVersion: isCurrentVersion,
            lastAccessTime: lastAccessTime,
            leaseDuration: leaseDuration,
            leaseState: leaseState,
            leaseStatus: leaseStatus,
            legalHold: legalHold,
            orPolicyId: orPolicyId,
            requestId: requestId,
            serverEncrypted: serverEncrypted,
            smartAccessTier: smartAccessTier,
            structuredBody: structuredBody,
            structuredContentLength: structuredContentLength,
            tagCount: tagCount,
            versionId: versionId
        )
    }

    public var prefixed: [String: [String: String]] { ["x-ms-meta-": metadata, "x-ms-or-": objectReplication] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Ranges")
        public var acceptRanges: String?
        @Named("Cache-Control")
        public var cacheControl: String?
        @Named("Content-Disposition")
        public var contentDisposition: String?
        @Named("Content-Encoding")
        public var contentEncoding: String?
        @Named("Content-Language")
        public var contentLanguage: String?
        @Named("Content-Length")
        public var contentLength: Int64?
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Content-Range")
        public var contentRange: String?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-access-tier")
        public var accessTier: String?
        @Named("x-ms-access-tier-change-time")
        public var accessTierChangeTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-access-tier-inferred")
        public var accessTierInferred: Bool?
        @Named("x-ms-blob-committed-block-count")
        public var blobCommittedBlockCount: Int32?
        @Named("x-ms-blob-content-md5")
        public var blobContentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-blob-sealed")
        public var blobSealed: Bool?
        @Named("x-ms-blob-sequence-number")
        public var blobSequenceNumber: Int64?
        @Named("x-ms-blob-type")
        public var blobType: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.BlobType?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-copy-completion-time")
        public var copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-copy-id")
        public var copyId: String?
        @Named("x-ms-copy-progress")
        public var copyProgress: String?
        @Named("x-ms-copy-source")
        public var copySource: String?
        @Named("x-ms-copy-status")
        public var copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.CopyStatus?
        @Named("x-ms-copy-status-description")
        public var copyStatusDescription: String?
        @Named("x-ms-creation-time")
        public var creationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-download-hint")
        public var downloadHint: String?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-immutability-policy-mode")
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.ImmutabilityPolicyMode?
        @Named("x-ms-immutability-policy-until-date")
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-is-current-version")
        public var isCurrentVersion: Bool?
        @Named("x-ms-last-access-time")
        public var lastAccessTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-lease-duration")
        public var leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.LeaseDuration?
        @Named("x-ms-lease-state")
        public var leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.LeaseState?
        @Named("x-ms-lease-status")
        public var leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.LeaseStatus?
        @Named("x-ms-legal-hold")
        public var legalHold: Bool?
        @Named("x-ms-or-policy-id")
        public var orPolicyId: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-server-encrypted")
        public var serverEncrypted: Bool?
        @Named("x-ms-smart-access-tier")
        public var smartAccessTier: String?
        @Named("x-ms-structured-body")
        public var structuredBody: String?
        @Named("x-ms-structured-content-length")
        public var structuredContentLength: Int64?
        @Named("x-ms-tag-count")
        public var tagCount: Int64?
        @Named("x-ms-version-id")
        public var versionId: String?

        @inline(never)
        public init(
            acceptRanges: String? = nil,
            cacheControl: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentLength: Int64? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentRange: String? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accessTier: String? = nil,
            accessTierChangeTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accessTierInferred: Bool? = nil,
            blobCommittedBlockCount: Int32? = nil,
            blobContentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            blobSealed: Bool? = nil,
            blobSequenceNumber: Int64? = nil,
            blobType: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.BlobType? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            copyId: String? = nil,
            copyProgress: String? = nil,
            copySource: String? = nil,
            copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.CopyStatus? = nil,
            copyStatusDescription: String? = nil,
            creationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            downloadHint: String? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.ImmutabilityPolicyMode? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            isCurrentVersion: Bool? = nil,
            lastAccessTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.LeaseDuration? = nil,
            leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.LeaseState? = nil,
            leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.DownloadHeaders.Values.LeaseStatus? = nil,
            legalHold: Bool? = nil,
            orPolicyId: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            serverEncrypted: Bool? = nil,
            smartAccessTier: String? = nil,
            structuredBody: String? = nil,
            structuredContentLength: Int64? = nil,
            tagCount: Int64? = nil,
            versionId: String? = nil
        ) {
            self.acceptRanges = acceptRanges
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentLength = contentLength
            self.contentMd5 = contentMd5
            self.contentRange = contentRange
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.accessTier = accessTier
            self.accessTierChangeTime = accessTierChangeTime
            self.accessTierInferred = accessTierInferred
            self.blobCommittedBlockCount = blobCommittedBlockCount
            self.blobContentMd5 = blobContentMd5
            self.blobSealed = blobSealed
            self.blobSequenceNumber = blobSequenceNumber
            self.blobType = blobType
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.copyCompletionTime = copyCompletionTime
            self.copyId = copyId
            self.copyProgress = copyProgress
            self.copySource = copySource
            self.copyStatus = copyStatus
            self.copyStatusDescription = copyStatusDescription
            self.creationTime = creationTime
            self.downloadHint = downloadHint
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.isCurrentVersion = isCurrentVersion
            self.lastAccessTime = lastAccessTime
            self.leaseDuration = leaseDuration
            self.leaseState = leaseState
            self.leaseStatus = leaseStatus
            self.legalHold = legalHold
            self.orPolicyId = orPolicyId
            self.requestId = requestId
            self.serverEncrypted = serverEncrypted
            self.smartAccessTier = smartAccessTier
            self.structuredBody = structuredBody
            self.structuredContentLength = structuredContentLength
            self.tagCount = tagCount
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CopyFromUrlHeaders {
    public static var names: [String] {
        [
            "Content-MD5",
            "Date",
            "ETag",
            "Last-Modified",
            "x-ms-client-request-id",
            "x-ms-content-crc64",
            "x-ms-copy-id",
            "x-ms-copy-status",
            "x-ms-encryption-scope",
            "x-ms-request-id",
            "x-ms-version-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            contentMd5: values.contentMd5,
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            clientRequestId: values.clientRequestId,
            contentCrc64: values.contentCrc64,
            copyId: values.copyId,
            copyStatus: values.copyStatus,
            encryptionScope: values.encryptionScope,
            requestId: values.requestId,
            versionId: values.versionId
        )
    }

    public var values: Values {
        .init(
            contentMd5: contentMd5,
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            clientRequestId: clientRequestId,
            contentCrc64: contentCrc64,
            copyId: copyId,
            copyStatus: copyStatus,
            encryptionScope: encryptionScope,
            requestId: requestId,
            versionId: versionId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CopyFromUrlHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-copy-id")
        public var copyId: String?
        @Named("x-ms-copy-status")
        public var copyStatus: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-version-id")
        public var versionId: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            copyId: String? = nil,
            copyStatus: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            versionId: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.copyId = copyId
            self.copyStatus = copyStatus
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.DeleteContainerBlobHeaders {
    public static var names: [String] { ["Date", "x-ms-client-request-id", "x-ms-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(date: values.date, clientRequestId: values.clientRequestId, requestId: values.requestId)
    }

    public var values: Values { .init(date: date, clientRequestId: clientRequestId, requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.DeleteContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.date = date
            self.clientRequestId = clientRequestId
            self.requestId = requestId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.ArchiveStatus {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.BlobType {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.CopyStatus {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.ImmutabilityPolicyMode {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.LeaseDuration {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.LeaseState {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.LeaseStatus {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.RehydratePriority {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values {
    public enum ArchiveStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case rehydratePendingToHot
        case rehydratePendingToCool
        case rehydratePendingToCold
        case rehydratePendingToSmart
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values {
    public enum BlobType: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case blockBlob
        case pageBlob
        case appendBlob
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values {
    public enum CopyStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case aborted
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values {
    public enum ImmutabilityPolicyMode: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case mutable
        case locked
        case unlocked
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values {
    public enum LeaseDuration: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case infinite
        case fixed
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values {
    public enum LeaseState: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case leased
        case expired
        case breaking
        case broken
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values {
    public enum LeaseStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case unlocked
        case locked
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values {
    public enum RehydratePriority: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case standard
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders {
    public static var names: [String] {
        [
            "Accept-Ranges",
            "Cache-Control",
            "Content-Disposition",
            "Content-Encoding",
            "Content-Language",
            "Content-Length",
            "Content-MD5",
            "Content-Type",
            "Date",
            "ETag",
            "Last-Modified",
            "x-ms-access-tier",
            "x-ms-access-tier-change-time",
            "x-ms-access-tier-inferred",
            "x-ms-archive-status",
            "x-ms-blob-committed-block-count",
            "x-ms-blob-sealed",
            "x-ms-blob-sequence-number",
            "x-ms-blob-type",
            "x-ms-client-request-id",
            "x-ms-copy-completion-time",
            "x-ms-copy-destination-snapshot",
            "x-ms-copy-id",
            "x-ms-copy-progress",
            "x-ms-copy-source",
            "x-ms-copy-status",
            "x-ms-copy-status-description",
            "x-ms-creation-time",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-scope",
            "x-ms-expiry-time",
            "x-ms-immutability-policy-mode",
            "x-ms-immutability-policy-until-date",
            "x-ms-incremental-copy",
            "x-ms-is-current-version",
            "x-ms-last-access-time",
            "x-ms-lease-duration",
            "x-ms-lease-state",
            "x-ms-lease-status",
            "x-ms-legal-hold",
            "x-ms-or-policy-id",
            "x-ms-rehydrate-priority",
            "x-ms-request-id",
            "x-ms-server-encrypted",
            "x-ms-smart-access-tier",
            "x-ms-tag-count",
            "x-ms-version-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-ms-meta-", "x-ms-or-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            acceptRanges: values.acceptRanges,
            cacheControl: values.cacheControl,
            contentDisposition: values.contentDisposition,
            contentEncoding: values.contentEncoding,
            contentLanguage: values.contentLanguage,
            contentLength: values.contentLength,
            contentMd5: values.contentMd5,
            contentType: values.contentType,
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            accessTier: values.accessTier,
            accessTierChangeTime: values.accessTierChangeTime,
            accessTierInferred: values.accessTierInferred,
            archiveStatus: values.archiveStatus,
            blobCommittedBlockCount: values.blobCommittedBlockCount,
            blobSealed: values.blobSealed,
            blobSequenceNumber: values.blobSequenceNumber,
            blobType: values.blobType,
            clientRequestId: values.clientRequestId,
            copyCompletionTime: values.copyCompletionTime,
            copyDestinationSnapshot: values.copyDestinationSnapshot,
            copyId: values.copyId,
            copyProgress: values.copyProgress,
            copySource: values.copySource,
            copyStatus: values.copyStatus,
            copyStatusDescription: values.copyStatusDescription,
            creationTime: values.creationTime,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionScope: values.encryptionScope,
            expiryTime: values.expiryTime,
            immutabilityPolicyMode: values.immutabilityPolicyMode,
            immutabilityPolicyUntilDate: values.immutabilityPolicyUntilDate,
            incrementalCopy: values.incrementalCopy,
            isCurrentVersion: values.isCurrentVersion,
            lastAccessTime: values.lastAccessTime,
            leaseDuration: values.leaseDuration,
            leaseState: values.leaseState,
            leaseStatus: values.leaseStatus,
            legalHold: values.legalHold,
            orPolicyId: values.orPolicyId,
            rehydratePriority: values.rehydratePriority,
            requestId: values.requestId,
            serverEncrypted: values.serverEncrypted,
            smartAccessTier: values.smartAccessTier,
            tagCount: values.tagCount,
            versionId: values.versionId,
            metadata: prefixed["x-ms-meta-"] ?? [:],
            objectReplication: prefixed["x-ms-or-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            acceptRanges: acceptRanges,
            cacheControl: cacheControl,
            contentDisposition: contentDisposition,
            contentEncoding: contentEncoding,
            contentLanguage: contentLanguage,
            contentLength: contentLength,
            contentMd5: contentMd5,
            contentType: contentType,
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            accessTier: accessTier,
            accessTierChangeTime: accessTierChangeTime,
            accessTierInferred: accessTierInferred,
            archiveStatus: archiveStatus,
            blobCommittedBlockCount: blobCommittedBlockCount,
            blobSealed: blobSealed,
            blobSequenceNumber: blobSequenceNumber,
            blobType: blobType,
            clientRequestId: clientRequestId,
            copyCompletionTime: copyCompletionTime,
            copyDestinationSnapshot: copyDestinationSnapshot,
            copyId: copyId,
            copyProgress: copyProgress,
            copySource: copySource,
            copyStatus: copyStatus,
            copyStatusDescription: copyStatusDescription,
            creationTime: creationTime,
            encryptionKeySha256: encryptionKeySha256,
            encryptionScope: encryptionScope,
            expiryTime: expiryTime,
            immutabilityPolicyMode: immutabilityPolicyMode,
            immutabilityPolicyUntilDate: immutabilityPolicyUntilDate,
            incrementalCopy: incrementalCopy,
            isCurrentVersion: isCurrentVersion,
            lastAccessTime: lastAccessTime,
            leaseDuration: leaseDuration,
            leaseState: leaseState,
            leaseStatus: leaseStatus,
            legalHold: legalHold,
            orPolicyId: orPolicyId,
            rehydratePriority: rehydratePriority,
            requestId: requestId,
            serverEncrypted: serverEncrypted,
            smartAccessTier: smartAccessTier,
            tagCount: tagCount,
            versionId: versionId
        )
    }

    public var prefixed: [String: [String: String]] { ["x-ms-meta-": metadata, "x-ms-or-": objectReplication] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Ranges")
        public var acceptRanges: String?
        @Named("Cache-Control")
        public var cacheControl: String?
        @Named("Content-Disposition")
        public var contentDisposition: String?
        @Named("Content-Encoding")
        public var contentEncoding: String?
        @Named("Content-Language")
        public var contentLanguage: String?
        @Named("Content-Length")
        public var contentLength: Int64?
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Content-Type")
        public var contentType: String?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-access-tier")
        public var accessTier: String?
        @Named("x-ms-access-tier-change-time")
        public var accessTierChangeTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-access-tier-inferred")
        public var accessTierInferred: Bool?
        @Named("x-ms-archive-status")
        public var archiveStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.ArchiveStatus?
        @Named("x-ms-blob-committed-block-count")
        public var blobCommittedBlockCount: Int32?
        @Named("x-ms-blob-sealed")
        public var blobSealed: Bool?
        @Named("x-ms-blob-sequence-number")
        public var blobSequenceNumber: Int64?
        @Named("x-ms-blob-type")
        public var blobType: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.BlobType?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-copy-completion-time")
        public var copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-copy-destination-snapshot")
        public var copyDestinationSnapshot: String?
        @Named("x-ms-copy-id")
        public var copyId: String?
        @Named("x-ms-copy-progress")
        public var copyProgress: String?
        @Named("x-ms-copy-source")
        public var copySource: String?
        @Named("x-ms-copy-status")
        public var copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.CopyStatus?
        @Named("x-ms-copy-status-description")
        public var copyStatusDescription: String?
        @Named("x-ms-creation-time")
        public var creationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-expiry-time")
        public var expiryTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-immutability-policy-mode")
        public var immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.ImmutabilityPolicyMode?
        @Named("x-ms-immutability-policy-until-date")
        public var immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-incremental-copy")
        public var incrementalCopy: Bool?
        @Named("x-ms-is-current-version")
        public var isCurrentVersion: Bool?
        @Named("x-ms-last-access-time")
        public var lastAccessTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-lease-duration")
        public var leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.LeaseDuration?
        @Named("x-ms-lease-state")
        public var leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.LeaseState?
        @Named("x-ms-lease-status")
        public var leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.LeaseStatus?
        @Named("x-ms-legal-hold")
        public var legalHold: Bool?
        @Named("x-ms-or-policy-id")
        public var orPolicyId: String?
        @Named("x-ms-rehydrate-priority")
        public var rehydratePriority: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.RehydratePriority?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-server-encrypted")
        public var serverEncrypted: Bool?
        @Named("x-ms-smart-access-tier")
        public var smartAccessTier: String?
        @Named("x-ms-tag-count")
        public var tagCount: Int64?
        @Named("x-ms-version-id")
        public var versionId: String?

        @inline(never)
        public init(
            acceptRanges: String? = nil,
            cacheControl: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentLength: Int64? = nil,
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentType: String? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accessTier: String? = nil,
            accessTierChangeTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            accessTierInferred: Bool? = nil,
            archiveStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.ArchiveStatus? = nil,
            blobCommittedBlockCount: Int32? = nil,
            blobSealed: Bool? = nil,
            blobSequenceNumber: Int64? = nil,
            blobType: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.BlobType? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            copyCompletionTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            copyDestinationSnapshot: String? = nil,
            copyId: String? = nil,
            copyProgress: String? = nil,
            copySource: String? = nil,
            copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.CopyStatus? = nil,
            copyStatusDescription: String? = nil,
            creationTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            expiryTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            immutabilityPolicyMode: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.ImmutabilityPolicyMode? = nil,
            immutabilityPolicyUntilDate: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            incrementalCopy: Bool? = nil,
            isCurrentVersion: Bool? = nil,
            lastAccessTime: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            leaseDuration: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.LeaseDuration? = nil,
            leaseState: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.LeaseState? = nil,
            leaseStatus: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.LeaseStatus? = nil,
            legalHold: Bool? = nil,
            orPolicyId: String? = nil,
            rehydratePriority: MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerBlobHeaders.Values.RehydratePriority? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            serverEncrypted: Bool? = nil,
            smartAccessTier: String? = nil,
            tagCount: Int64? = nil,
            versionId: String? = nil
        ) {
            self.acceptRanges = acceptRanges
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentLength = contentLength
            self.contentMd5 = contentMd5
            self.contentType = contentType
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.accessTier = accessTier
            self.accessTierChangeTime = accessTierChangeTime
            self.accessTierInferred = accessTierInferred
            self.archiveStatus = archiveStatus
            self.blobCommittedBlockCount = blobCommittedBlockCount
            self.blobSealed = blobSealed
            self.blobSequenceNumber = blobSequenceNumber
            self.blobType = blobType
            self.clientRequestId = clientRequestId
            self.copyCompletionTime = copyCompletionTime
            self.copyDestinationSnapshot = copyDestinationSnapshot
            self.copyId = copyId
            self.copyProgress = copyProgress
            self.copySource = copySource
            self.copyStatus = copyStatus
            self.copyStatusDescription = copyStatusDescription
            self.creationTime = creationTime
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.expiryTime = expiryTime
            self.immutabilityPolicyMode = immutabilityPolicyMode
            self.immutabilityPolicyUntilDate = immutabilityPolicyUntilDate
            self.incrementalCopy = incrementalCopy
            self.isCurrentVersion = isCurrentVersion
            self.lastAccessTime = lastAccessTime
            self.leaseDuration = leaseDuration
            self.leaseState = leaseState
            self.leaseStatus = leaseStatus
            self.legalHold = legalHold
            self.orPolicyId = orPolicyId
            self.rehydratePriority = rehydratePriority
            self.requestId = requestId
            self.serverEncrypted = serverEncrypted
            self.smartAccessTier = smartAccessTier
            self.tagCount = tagCount
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.UploadBlockBlobFromUrlHeaders {
    public static var names: [String] {
        [
            "Content-MD5",
            "Date",
            "ETag",
            "Last-Modified",
            "x-ms-client-request-id",
            "x-ms-content-crc64",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-scope",
            "x-ms-request-id",
            "x-ms-request-server-encrypted",
            "x-ms-version-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            contentMd5: values.contentMd5,
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            clientRequestId: values.clientRequestId,
            contentCrc64: values.contentCrc64,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionScope: values.encryptionScope,
            requestId: values.requestId,
            requestServerEncrypted: values.requestServerEncrypted,
            versionId: values.versionId
        )
    }

    public var values: Values {
        .init(
            contentMd5: contentMd5,
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            clientRequestId: clientRequestId,
            contentCrc64: contentCrc64,
            encryptionKeySha256: encryptionKeySha256,
            encryptionScope: encryptionScope,
            requestId: requestId,
            requestServerEncrypted: requestServerEncrypted,
            versionId: versionId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.UploadBlockBlobFromUrlHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-server-encrypted")
        public var requestServerEncrypted: Bool?
        @Named("x-ms-version-id")
        public var versionId: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            versionId: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CreatePageBlobHeaders {
    public static var names: [String] {
        [
            "Content-MD5",
            "Date",
            "ETag",
            "Last-Modified",
            "x-ms-client-request-id",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-scope",
            "x-ms-request-id",
            "x-ms-request-server-encrypted",
            "x-ms-version-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            contentMd5: values.contentMd5,
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            clientRequestId: values.clientRequestId,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionScope: values.encryptionScope,
            requestId: values.requestId,
            requestServerEncrypted: values.requestServerEncrypted,
            versionId: values.versionId
        )
    }

    public var values: Values {
        .init(
            contentMd5: contentMd5,
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            clientRequestId: clientRequestId,
            encryptionKeySha256: encryptionKeySha256,
            encryptionScope: encryptionScope,
            requestId: requestId,
            requestServerEncrypted: requestServerEncrypted,
            versionId: versionId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CreatePageBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-server-encrypted")
        public var requestServerEncrypted: Bool?
        @Named("x-ms-version-id")
        public var versionId: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            versionId: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.StartCopyFromUrlHeaders.Values.CopyStatus {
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

extension MicrosoftAzureStorageBlobContracts.API.Reply.StartCopyFromUrlHeaders.Values {
    public enum CopyStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case aborted
        case other(String)
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.StartCopyFromUrlHeaders {
    public static var names: [String] { ["Date", "ETag", "Last-Modified", "x-ms-client-request-id", "x-ms-copy-id", "x-ms-copy-status", "x-ms-request-id", "x-ms-version-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            clientRequestId: values.clientRequestId,
            copyId: values.copyId,
            copyStatus: values.copyStatus,
            requestId: values.requestId,
            versionId: values.versionId
        )
    }

    public var values: Values {
        .init(date: date, eTag: eTag, lastModified: lastModified, clientRequestId: clientRequestId, copyId: copyId, copyStatus: copyStatus, requestId: requestId, versionId: versionId)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.StartCopyFromUrlHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-copy-id")
        public var copyId: String?
        @Named("x-ms-copy-status")
        public var copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.StartCopyFromUrlHeaders.Values.CopyStatus?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-version-id")
        public var versionId: String?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            copyId: String? = nil,
            copyStatus: MicrosoftAzureStorageBlobContracts.API.Reply.StartCopyFromUrlHeaders.Values.CopyStatus? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            versionId: String? = nil
        ) {
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.copyId = copyId
            self.copyStatus = copyStatus
            self.requestId = requestId
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CreateAppendBlobHeaders {
    public static var names: [String] {
        [
            "Content-MD5",
            "Date",
            "ETag",
            "Last-Modified",
            "x-ms-client-request-id",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-scope",
            "x-ms-request-id",
            "x-ms-request-server-encrypted",
            "x-ms-version-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            contentMd5: values.contentMd5,
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            clientRequestId: values.clientRequestId,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionScope: values.encryptionScope,
            requestId: values.requestId,
            requestServerEncrypted: values.requestServerEncrypted,
            versionId: values.versionId
        )
    }

    public var values: Values {
        .init(
            contentMd5: contentMd5,
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            clientRequestId: clientRequestId,
            encryptionKeySha256: encryptionKeySha256,
            encryptionScope: encryptionScope,
            requestId: requestId,
            requestServerEncrypted: requestServerEncrypted,
            versionId: versionId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.CreateAppendBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-server-encrypted")
        public var requestServerEncrypted: Bool?
        @Named("x-ms-version-id")
        public var versionId: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            versionId: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.UploadBlockBlobHeaders {
    public static var names: [String] {
        [
            "Content-MD5",
            "Date",
            "ETag",
            "Last-Modified",
            "x-ms-client-request-id",
            "x-ms-content-crc64",
            "x-ms-encryption-key-sha256",
            "x-ms-encryption-scope",
            "x-ms-request-id",
            "x-ms-request-server-encrypted",
            "x-ms-structured-body",
            "x-ms-version-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            contentMd5: values.contentMd5,
            date: values.date,
            eTag: values.eTag,
            lastModified: values.lastModified,
            clientRequestId: values.clientRequestId,
            contentCrc64: values.contentCrc64,
            encryptionKeySha256: values.encryptionKeySha256,
            encryptionScope: values.encryptionScope,
            requestId: values.requestId,
            requestServerEncrypted: values.requestServerEncrypted,
            structuredBody: values.structuredBody,
            versionId: values.versionId
        )
    }

    public var values: Values {
        .init(
            contentMd5: contentMd5,
            date: date,
            eTag: eTag,
            lastModified: lastModified,
            clientRequestId: clientRequestId,
            contentCrc64: contentCrc64,
            encryptionKeySha256: encryptionKeySha256,
            encryptionScope: encryptionScope,
            requestId: requestId,
            requestServerEncrypted: requestServerEncrypted,
            structuredBody: structuredBody,
            versionId: versionId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureStorageBlobContracts.API.Reply.UploadBlockBlobHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>?
        @Named("x-ms-client-request-id")
        public var clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-content-crc64")
        public var contentCrc64: IETF.RFC.`4648`.Base64.Bytes?
        @Named("x-ms-encryption-key-sha256")
        public var encryptionKeySha256: String?
        @Named("x-ms-encryption-scope")
        public var encryptionScope: String?
        @Named("x-ms-request-id")
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("x-ms-request-server-encrypted")
        public var requestServerEncrypted: Bool?
        @Named("x-ms-structured-body")
        public var structuredBody: String?
        @Named("x-ms-version-id")
        public var versionId: String?

        public init(
            contentMd5: IETF.RFC.`4648`.Base64.Bytes? = nil,
            date: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            eTag: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
            clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contentCrc64: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionKeySha256: String? = nil,
            encryptionScope: String? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestServerEncrypted: Bool? = nil,
            structuredBody: String? = nil,
            versionId: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.date = date
            self.eTag = eTag
            self.lastModified = lastModified
            self.clientRequestId = clientRequestId
            self.contentCrc64 = contentCrc64
            self.encryptionKeySha256 = encryptionKeySha256
            self.encryptionScope = encryptionScope
            self.requestId = requestId
            self.requestServerEncrypted = requestServerEncrypted
            self.structuredBody = structuredBody
            self.versionId = versionId
        }
    }
}

extension MicrosoftAzureStorageBlobContracts.API {
    public typealias Request = MicrosoftAzureStorageBlobContracts1.Request
}
