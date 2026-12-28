public import Byte
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Microsoft_Azure_Storage_Blob_Contracts_1
public import Microsoft_Azure_Storage_Blob_Types

extension Microsoft.Azure.Storage.Blob.Path {
    public struct Container: Sendable {
        package let contract: MicrosoftAzureStorageBlobContracts.API
        package let container: String
    }
}

extension Microsoft.Azure.Storage.Blob.Path {
    public func container(_ container: String) -> Microsoft.Azure.Storage.Blob.Path.Container { .init(contract: contract, container: container) }
}

extension Microsoft.Azure.Storage.Blob.Path.Container {
    public func changeLease(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.changeLease(container: self.container, query, headers)
    }

    public func acquireLease(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.acquireLease(container: self.container, query, headers)
    }

    public func releaseLease(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.releaseLease(container: self.container, query, headers)
    }

    public func renewLease(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.renewLease(container: self.container, query, headers)
    }

    public func breakLease(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.breakLease(container: self.container, query, headers)
    }

    public func listBlobsByHierarchyArrow(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> [Byte] {
        try await self.contract.listBlobsByHierarchyArrow(container: self.container, query, headers).body
    }

    public func rename(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.RenameQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.RenameHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.rename(container: self.container, query, headers)
    }

    public func delete(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.delete(container: self.container, query, headers)
    }

    public func listBlobsArrow(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> [Byte] {
        try await self.contract.listBlobsArrow(container: self.container, query, headers).body
    }

    public func setAccessPolicy(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetAccessPolicyQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetAccessPolicyHeaders,
        _ request: Microsoft.Azure.Storage.Blob.SignedIdentifiers? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setAccessPolicy(container: self.container, query, headers, request)
    }

    public func submitBatch(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchContainerHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> [Byte] {
        try await self.contract.submitBatch(container: self.container, query, headers, request).body
    }

    public func findBlobsByTags(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.FilteredBlobResponse {
        try await self.contract.findBlobsByTags(container: self.container, query, headers).body
    }

    public func listBlobsByHierarchy(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.ListBlobsHierarchicalResponse {
        try await self.contract.listBlobsByHierarchy(container: self.container, query, headers).body
    }

    public func getAccessPolicy(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetAccessPolicyQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetAccessPolicyHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.SignedIdentifiers {
        try await self.contract.getAccessPolicy(container: self.container, query, headers).body
    }

    public func listBlobs(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.ListBlobsResponse {
        try await self.contract.listBlobs(container: self.container, query, headers).body
    }

    public func getAccountInfo(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.getAccountInfo(container: self.container, query, headers)
    }

    public func setMetadata(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setMetadata(container: self.container, query, headers)
    }

    public func restore(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.RestoreQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.RestoreHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.restore(container: self.container, query, headers)
    }

    public func createSession(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.CreateSessionQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.CreateSessionHeaders,
        _ request: MicrosoftAzureStorageBlobContracts1.Request.CreateSession
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.CreateSessionResponse {
        try await self.contract.createSession(container: self.container, query, headers, request).body
    }

    public func create(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.CreateQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.CreateHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.create(container: self.container, query, headers)
    }

    public func getProperties(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.getProperties(container: self.container, query, headers)
    }

    public func changeLeaseReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ChangeLeaseContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.changeLease(container: self.container, query, headers)
    }

    public func acquireLeaseReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.AcquireLeaseContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.acquireLease(container: self.container, query, headers)
    }

    public func releaseLeaseReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ReleaseLeaseContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.releaseLease(container: self.container, query, headers)
    }

    public func renewLeaseReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.RenewLeaseContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.renewLease(container: self.container, query, headers)
    }

    public func breakLeaseReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.BreakLeaseContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.breakLease(container: self.container, query, headers)
    }

    public func listBlobsByHierarchyArrowReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsByHierarchyArrowHeaders, [Byte]> {
        try await self.contract.listBlobsByHierarchyArrow(container: self.container, query, headers)
    }

    public func renameReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.RenameQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.RenameHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.RenameHeaders, HTTP.Reply.Nothing> {
        try await self.contract.rename(container: self.container, query, headers)
    }

    public func deleteReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.DeleteContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.delete(container: self.container, query, headers)
    }

    public func listBlobsArrowReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsArrowHeaders, [Byte]> {
        try await self.contract.listBlobsArrow(container: self.container, query, headers)
    }

    public func setAccessPolicyReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetAccessPolicyQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetAccessPolicyHeaders,
        _ request: Microsoft.Azure.Storage.Blob.SignedIdentifiers? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetAccessPolicyHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setAccessPolicy(container: self.container, query, headers, request)
    }

    public func submitBatchReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchContainerHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SubmitBatchContainerHeaders, [Byte]> {
        try await self.contract.submitBatch(container: self.container, query, headers, request)
    }

    public func findBlobsByTagsReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.FindBlobsByTagsContainerHeaders, Microsoft.Azure.Storage.Blob.FilteredBlobResponse>
    {
        try await self.contract.findBlobsByTags(container: self.container, query, headers)
    }

    public func listBlobsByHierarchyReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsByHierarchyHeaders, Microsoft.Azure.Storage.Blob.ListBlobsHierarchicalResponse>
    {
        try await self.contract.listBlobsByHierarchy(container: self.container, query, headers)
    }

    public func getAccessPolicyReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetAccessPolicyQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetAccessPolicyHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetAccessPolicyHeaders, Microsoft.Azure.Storage.Blob.SignedIdentifiers> {
        try await self.contract.getAccessPolicy(container: self.container, query, headers)
    }

    public func listBlobsReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ListBlobsHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsHeaders, Microsoft.Azure.Storage.Blob.ListBlobsResponse> {
        try await self.contract.listBlobs(container: self.container, query, headers)
    }

    public func getAccountInfoReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.getAccountInfo(container: self.container, query, headers)
    }

    public func setMetadataReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetMetadataContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setMetadata(container: self.container, query, headers)
    }

    public func restoreReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.RestoreQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.RestoreHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.RestoreHeaders, HTTP.Reply.Nothing> {
        try await self.contract.restore(container: self.container, query, headers)
    }

    public func createSessionReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.CreateSessionQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.CreateSessionHeaders,
        _ request: MicrosoftAzureStorageBlobContracts1.Request.CreateSession
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CreateSessionHeaders, Microsoft.Azure.Storage.Blob.CreateSessionResponse> {
        try await self.contract.createSession(container: self.container, query, headers, request)
    }

    public func createReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.CreateQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.CreateHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.create(container: self.container, query, headers)
    }

    public func getPropertiesReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.getProperties(container: self.container, query, headers)
    }
}
