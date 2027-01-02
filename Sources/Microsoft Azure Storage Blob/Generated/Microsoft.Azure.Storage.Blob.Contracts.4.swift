public import Byte
public import Coder
import Form_IETF_RFC_4122
import Form_IETF_RFC_9110
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Microsoft_Azure_Storage_Blob_Contracts_1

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
        leaseId: String,
        proposedLeaseId: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
        ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.changeLease(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerQueryHeaders(
                leaseId: leaseId,
                proposedLeaseId: proposedLeaseId,
                clientRequestId: clientRequestId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince
            )
        )
    }

    public func acquireLease(
        leaseDuration: Int32,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        proposedLeaseId: String? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
        ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.acquireLease(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerQueryHeaders(
                leaseDuration: leaseDuration,
                clientRequestId: clientRequestId,
                proposedLeaseId: proposedLeaseId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince
            )
        )
    }

    public func releaseLease(
        leaseId: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
        ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.releaseLease(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerQueryHeaders(
                leaseId: leaseId,
                clientRequestId: clientRequestId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince
            )
        )
    }

    public func renewLease(
        leaseId: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
        ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.renewLease(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerQueryHeaders(
                leaseId: leaseId,
                clientRequestId: clientRequestId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince
            )
        )
    }

    public func breakLease(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
        ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
        leaseBreakPeriod: Int32? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.breakLease(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerQueryHeaders(
                clientRequestId: clientRequestId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                leaseBreakPeriod: leaseBreakPeriod
            )
        )
    }

    public func listBlobsByHierarchyArrow(
        delimiter: String,
        prefix: String? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowQuery.Include>? = nil,
        timeout: Int32? = nil,
        startFrom: String? = nil,
        endBefore: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> [Byte] {
        try await self.contract.listBlobsByHierarchyArrow(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowQuery(
                delimiter: delimiter,
                prefix: prefix,
                marker: marker,
                maxResults: maxResults,
                include: include,
                timeout: timeout,
                startFrom: startFrom,
                endBefore: endBefore
            ),
            MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowHeaders(clientRequestId: clientRequestId)
        ).body
    }

    public func rename(
        sourceContainerName: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sourceLeaseId: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.rename(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.RenameQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.RenameHeaders(sourceContainerName: sourceContainerName, clientRequestId: clientRequestId, sourceLeaseId: sourceLeaseId)
        )
    }

    public func delete(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
        ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.delete(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerQueryHeaders(
                clientRequestId: clientRequestId,
                leaseId: leaseId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince
            )
        )
    }

    public func listBlobsArrow(
        prefix: String? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowQuery.Include>? = nil,
        timeout: Int32? = nil,
        startFrom: String? = nil,
        endBefore: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> [Byte] {
        try await self.contract.listBlobsArrow(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowQuery(
                prefix: prefix,
                marker: marker,
                maxResults: maxResults,
                include: include,
                timeout: timeout,
                startFrom: startFrom,
                endBefore: endBefore
            ),
            MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowHeaders(clientRequestId: clientRequestId)
        ).body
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
        where: String,
        timeout: Int32? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerQuery.Include>? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.FilteredBlobResponse {
        try await self.contract.findBlobsByTags(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerQuery(where: `where`, timeout: timeout, marker: marker, maxResults: maxResults, include: include),
            MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerHeaders(clientRequestId: clientRequestId)
        ).body
    }

    public func listBlobsByHierarchy(
        delimiter: String,
        prefix: String? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyQuery.Include>? = nil,
        timeout: Int32? = nil,
        startFrom: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.ListBlobsHierarchicalResponse {
        try await self.contract.listBlobsByHierarchy(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyQuery(
                delimiter: delimiter,
                prefix: prefix,
                marker: marker,
                maxResults: maxResults,
                include: include,
                timeout: timeout,
                startFrom: startFrom
            ),
            MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyHeaders(clientRequestId: clientRequestId)
        ).body
    }

    public func getAccessPolicy(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.SignedIdentifiers {
        try await self.contract.getAccessPolicy(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.GetAccessPolicyQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetAccessPolicyHeaders(clientRequestId: clientRequestId, leaseId: leaseId)
        ).body
    }

    public func listBlobs(
        prefix: String? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListBlobsQuery.Include>? = nil,
        timeout: Int32? = nil,
        startFrom: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.ListBlobsResponse {
        try await self.contract.listBlobs(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.ListBlobsQuery(prefix: prefix, marker: marker, maxResults: maxResults, include: include, timeout: timeout, startFrom: startFrom),
            MicrosoftAzureStorageBlobContracts1.Request.ListBlobsHeaders(clientRequestId: clientRequestId)
        ).body
    }

    public func getAccountInfo(timeout: Int32? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.getAccountInfo(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerQueryHeaders(clientRequestId: clientRequestId)
        )
    }

    public func setMetadata(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setMetadata(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerQueryHeaders(clientRequestId: clientRequestId, leaseId: leaseId, ifModifiedSince: ifModifiedSince, metadata: metadata)
        )
    }

    public func restore(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        deletedContainerName: String? = nil,
        deletedContainerVersion: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.restore(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.RestoreQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.RestoreHeaders(clientRequestId: clientRequestId, deletedContainerName: deletedContainerName, deletedContainerVersion: deletedContainerVersion)
        )
    }

    public func createSession(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.CreateSessionResponse {
        try await self.contract.createSession(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.CreateSessionQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.CreateSessionHeaders(clientRequestId: clientRequestId),
            MicrosoftAzureStorageBlobContracts1.Request.CreateSession()
        ).body
    }

    public func create(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        blobPublicAccess: MicrosoftAzureStorageBlobContracts1.Request.CreateHeaders.Values.BlobPublicAccess? = nil,
        defaultEncryptionScope: String? = nil,
        denyEncryptionScopeOverride: Bool? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.create(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.CreateQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.CreateHeaders(
                clientRequestId: clientRequestId,
                blobPublicAccess: blobPublicAccess,
                defaultEncryptionScope: defaultEncryptionScope,
                denyEncryptionScopeOverride: denyEncryptionScopeOverride,
                metadata: metadata
            )
        )
    }

    public func getProperties(timeout: Int32? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, leaseId: String? = nil) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.getProperties(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerQueryHeaders(clientRequestId: clientRequestId, leaseId: leaseId)
        )
    }

    public func changeLeaseReply(
        leaseId: String,
        proposedLeaseId: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
        ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ChangeLeaseContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.changeLease(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.ChangeLeaseContainerQueryHeaders(
                leaseId: leaseId,
                proposedLeaseId: proposedLeaseId,
                clientRequestId: clientRequestId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince
            )
        )
    }

    public func acquireLeaseReply(
        leaseDuration: Int32,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        proposedLeaseId: String? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
        ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.AcquireLeaseContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.acquireLease(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.AcquireLeaseContainerQueryHeaders(
                leaseDuration: leaseDuration,
                clientRequestId: clientRequestId,
                proposedLeaseId: proposedLeaseId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince
            )
        )
    }

    public func releaseLeaseReply(
        leaseId: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
        ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ReleaseLeaseContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.releaseLease(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.ReleaseLeaseContainerQueryHeaders(
                leaseId: leaseId,
                clientRequestId: clientRequestId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince
            )
        )
    }

    public func renewLeaseReply(
        leaseId: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
        ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.RenewLeaseContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.renewLease(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.RenewLeaseContainerQueryHeaders(
                leaseId: leaseId,
                clientRequestId: clientRequestId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince
            )
        )
    }

    public func breakLeaseReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
        ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
        leaseBreakPeriod: Int32? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.BreakLeaseContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.breakLease(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.BreakLeaseContainerQueryHeaders(
                clientRequestId: clientRequestId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                leaseBreakPeriod: leaseBreakPeriod
            )
        )
    }

    public func listBlobsByHierarchyArrowReply(
        delimiter: String,
        prefix: String? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowQuery.Include>? = nil,
        timeout: Int32? = nil,
        startFrom: String? = nil,
        endBefore: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsByHierarchyArrowHeaders, [Byte]> {
        try await self.contract.listBlobsByHierarchyArrow(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowQuery(
                delimiter: delimiter,
                prefix: prefix,
                marker: marker,
                maxResults: maxResults,
                include: include,
                timeout: timeout,
                startFrom: startFrom,
                endBefore: endBefore
            ),
            MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyArrowHeaders(clientRequestId: clientRequestId)
        )
    }

    public func renameReply(
        sourceContainerName: String,
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sourceLeaseId: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.RenameHeaders, HTTP.Reply.Nothing> {
        try await self.contract.rename(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.RenameQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.RenameHeaders(sourceContainerName: sourceContainerName, clientRequestId: clientRequestId, sourceLeaseId: sourceLeaseId)
        )
    }

    public func deleteReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
        ifUnmodifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.DeleteContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.delete(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.DeleteContainerQueryHeaders(
                clientRequestId: clientRequestId,
                leaseId: leaseId,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince
            )
        )
    }

    public func listBlobsArrowReply(
        prefix: String? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowQuery.Include>? = nil,
        timeout: Int32? = nil,
        startFrom: String? = nil,
        endBefore: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsArrowHeaders, [Byte]> {
        try await self.contract.listBlobsArrow(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowQuery(
                prefix: prefix,
                marker: marker,
                maxResults: maxResults,
                include: include,
                timeout: timeout,
                startFrom: startFrom,
                endBefore: endBefore
            ),
            MicrosoftAzureStorageBlobContracts1.Request.ListBlobsArrowHeaders(clientRequestId: clientRequestId)
        )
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
        where: String,
        timeout: Int32? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerQuery.Include>? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.FindBlobsByTagsContainerHeaders, Microsoft.Azure.Storage.Blob.FilteredBlobResponse>
    {
        try await self.contract.findBlobsByTags(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerQuery(where: `where`, timeout: timeout, marker: marker, maxResults: maxResults, include: include),
            MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsContainerHeaders(clientRequestId: clientRequestId)
        )
    }

    public func listBlobsByHierarchyReply(
        delimiter: String,
        prefix: String? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyQuery.Include>? = nil,
        timeout: Int32? = nil,
        startFrom: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsByHierarchyHeaders, Microsoft.Azure.Storage.Blob.ListBlobsHierarchicalResponse>
    {
        try await self.contract.listBlobsByHierarchy(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyQuery(
                delimiter: delimiter,
                prefix: prefix,
                marker: marker,
                maxResults: maxResults,
                include: include,
                timeout: timeout,
                startFrom: startFrom
            ),
            MicrosoftAzureStorageBlobContracts1.Request.ListBlobsByHierarchyHeaders(clientRequestId: clientRequestId)
        )
    }

    public func getAccessPolicyReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetAccessPolicyHeaders, Microsoft.Azure.Storage.Blob.SignedIdentifiers> {
        try await self.contract.getAccessPolicy(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.GetAccessPolicyQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetAccessPolicyHeaders(clientRequestId: clientRequestId, leaseId: leaseId)
        )
    }

    public func listBlobsReply(
        prefix: String? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListBlobsQuery.Include>? = nil,
        timeout: Int32? = nil,
        startFrom: String? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ListBlobsHeaders, Microsoft.Azure.Storage.Blob.ListBlobsResponse> {
        try await self.contract.listBlobs(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.ListBlobsQuery(prefix: prefix, marker: marker, maxResults: maxResults, include: include, timeout: timeout, startFrom: startFrom),
            MicrosoftAzureStorageBlobContracts1.Request.ListBlobsHeaders(clientRequestId: clientRequestId)
        )
    }

    public func getAccountInfoReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.getAccountInfo(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoContainerQueryHeaders(clientRequestId: clientRequestId)
        )
    }

    public func setMetadataReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`9110`.Date>? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetMetadataContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setMetadata(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerQueryHeaders(clientRequestId: clientRequestId, leaseId: leaseId, ifModifiedSince: ifModifiedSince, metadata: metadata)
        )
    }

    public func restoreReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        deletedContainerName: String? = nil,
        deletedContainerVersion: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.RestoreHeaders, HTTP.Reply.Nothing> {
        try await self.contract.restore(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.RestoreQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.RestoreHeaders(clientRequestId: clientRequestId, deletedContainerName: deletedContainerName, deletedContainerVersion: deletedContainerVersion)
        )
    }

    public func createSessionReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CreateSessionHeaders, Microsoft.Azure.Storage.Blob.CreateSessionResponse> {
        try await self.contract.createSession(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.CreateSessionQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.CreateSessionHeaders(clientRequestId: clientRequestId),
            MicrosoftAzureStorageBlobContracts1.Request.CreateSession()
        )
    }

    public func createReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        blobPublicAccess: MicrosoftAzureStorageBlobContracts1.Request.CreateHeaders.Values.BlobPublicAccess? = nil,
        defaultEncryptionScope: String? = nil,
        denyEncryptionScopeOverride: Bool? = nil,
        metadata: [String: String] = [:]
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.create(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.CreateQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.CreateHeaders(
                clientRequestId: clientRequestId,
                blobPublicAccess: blobPublicAccess,
                defaultEncryptionScope: defaultEncryptionScope,
                denyEncryptionScopeOverride: denyEncryptionScopeOverride,
                metadata: metadata
            )
        )
    }

    public func getPropertiesReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        leaseId: String? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesContainerQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.getProperties(
            container: self.container,
            MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerQueryHeaders(clientRequestId: clientRequestId, leaseId: leaseId)
        )
    }
}
