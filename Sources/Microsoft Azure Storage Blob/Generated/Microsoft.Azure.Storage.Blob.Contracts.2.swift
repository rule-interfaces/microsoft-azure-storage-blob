public import Byte
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Microsoft_Azure_Storage_Blob_Contracts_1
public import Microsoft_Azure_Storage_Blob_Types

extension Microsoft.Azure.Storage.Blob {
    public struct Path: Sendable {
        package let contract: MicrosoftAzureStorageBlobContracts.API

        public init(_ api: MicrosoftAzureStorageBlobContracts.API) { contract = api }
    }
}

extension Microsoft.Azure.Storage.Blob.Path {
    public func submitBatch(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchQueryHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> [Byte] {
        try await self.contract.submitBatch(query, headers, request).body
    }

    public func findBlobsByTags(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.FilteredBlobResponse {
        try await self.contract.findBlobsByTags(query, headers).body
    }

    public func listContainers(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ListContainersQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ListContainersHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.ListContainersResponse {
        try await self.contract.listContainers(query, headers).body
    }

    public func getAccountInfo(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.getAccountInfo(query, headers)
    }

    public func getProperties(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.BlobServiceProperties {
        try await self.contract.getProperties(query, headers).body
    }

    public func setProperties(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQuery2,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQueryHeaders,
        _ request: MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQuery
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setProperties(query, headers, request)
    }

    public func getStatistics(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetStatisticsQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetStatisticsHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.StorageServiceStats {
        try await self.contract.getStatistics(query, headers).body
    }

    public func getUserDelegationKey(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKeyQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKeyHeaders,
        _ request: MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKey
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.UserDelegationKey {
        try await self.contract.getUserDelegationKey(query, headers, request).body
    }

    public func submitBatchReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchQueryHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SubmitBatchQueryHeaders, [Byte]> {
        try await self.contract.submitBatch(query, headers, request)
    }

    public func findBlobsByTagsReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.FindBlobsByTagsQueryHeaders, Microsoft.Azure.Storage.Blob.FilteredBlobResponse>
    {
        try await self.contract.findBlobsByTags(query, headers)
    }

    public func listContainersReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.ListContainersQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.ListContainersHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ListContainersHeaders, Microsoft.Azure.Storage.Blob.ListContainersResponse>
    {
        try await self.contract.listContainers(query, headers)
    }

    public func getAccountInfoReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.getAccountInfo(query, headers)
    }

    public func getPropertiesReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesQueryHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesQueryHeaders, Microsoft.Azure.Storage.Blob.BlobServiceProperties>
    {
        try await self.contract.getProperties(query, headers)
    }

    public func setPropertiesReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQuery2,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQueryHeaders,
        _ request: MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQuery
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetPropertiesQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setProperties(query, headers, request)
    }

    public func getStatisticsReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetStatisticsQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetStatisticsHeaders
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetStatisticsHeaders, Microsoft.Azure.Storage.Blob.StorageServiceStats> {
        try await self.contract.getStatistics(query, headers)
    }

    public func getUserDelegationKeyReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKeyQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKeyHeaders,
        _ request: MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKey
    ) async throws(Microsoft.Azure.Storage.Blob.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetUserDelegationKeyHeaders, Microsoft.Azure.Storage.Blob.UserDelegationKey>
    {
        try await self.contract.getUserDelegationKey(query, headers, request)
    }
}
