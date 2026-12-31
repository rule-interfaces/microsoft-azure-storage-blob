public import Byte
public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Microsoft_Azure_Storage_Blob_Contracts_1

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
        where: String,
        timeout: Int32? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQuery.Include>? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.FilteredBlobResponse {
        try await self.contract.findBlobsByTags(
            MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQuery(where: `where`, timeout: timeout, marker: marker, maxResults: maxResults, include: include),
            MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQueryHeaders(clientRequestId: clientRequestId)
        ).body
    }

    public func listContainers(
        prefix: String? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        timeout: Int32? = nil,
        include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListContainersQuery.Include>? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.ListContainersResponse {
        try await self.contract.listContainers(
            MicrosoftAzureStorageBlobContracts1.Request.ListContainersQuery(prefix: prefix, marker: marker, maxResults: maxResults, timeout: timeout, include: include),
            MicrosoftAzureStorageBlobContracts1.Request.ListContainersHeaders(clientRequestId: clientRequestId)
        ).body
    }

    public func getAccountInfo(timeout: Int32? = nil, clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.getAccountInfo(
            MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoQueryHeaders(clientRequestId: clientRequestId)
        )
    }

    public func getProperties(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.BlobServiceProperties {
        try await self.contract.getProperties(
            MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesQueryHeaders(clientRequestId: clientRequestId)
        ).body
    }

    public func setProperties(
        timeout: Int32? = nil,
        logging: Microsoft.Azure.Storage.Blob.Logging? = nil,
        hourMetrics: Microsoft.Azure.Storage.Blob.Metrics? = nil,
        minuteMetrics: Microsoft.Azure.Storage.Blob.Metrics? = nil,
        cors: [Microsoft.Azure.Storage.Blob.CorsRule]? = nil,
        defaultServiceVersion: String? = nil,
        deleteRetentionPolicy: Microsoft.Azure.Storage.Blob.RetentionPolicy? = nil,
        staticWebsite: Microsoft.Azure.Storage.Blob.StaticWebsite? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) {
        _ = try await self.contract.setProperties(
            MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQuery2(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQueryHeaders(clientRequestId: clientRequestId),
            MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQuery(
                logging: logging,
                hourMetrics: hourMetrics,
                minuteMetrics: minuteMetrics,
                cors: cors,
                defaultServiceVersion: defaultServiceVersion,
                deleteRetentionPolicy: deleteRetentionPolicy,
                staticWebsite: staticWebsite
            )
        )
    }

    public func getStatistics(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.StorageServiceStats {
        try await self.contract.getStatistics(
            MicrosoftAzureStorageBlobContracts1.Request.GetStatisticsQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetStatisticsHeaders(clientRequestId: clientRequestId)
        ).body
    }

    public func getUserDelegationKey(
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        timeout: Int32? = nil,
        delegatedUserTid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> Microsoft.Azure.Storage.Blob.UserDelegationKey {
        try await self.contract.getUserDelegationKey(
            MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKeyQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKeyHeaders(clientRequestId: clientRequestId),
            MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKey(start: start, expiry: expiry, delegatedUserTid: delegatedUserTid)
        ).body
    }

    public func submitBatchReply(
        _ query: MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchQuery,
        _ headers: MicrosoftAzureStorageBlobContracts1.Request.SubmitBatchQueryHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SubmitBatchQueryHeaders, [Byte]> {
        try await self.contract.submitBatch(query, headers, request)
    }

    public func findBlobsByTagsReply(
        where: String,
        timeout: Int32? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQuery.Include>? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.FindBlobsByTagsQueryHeaders, Microsoft.Azure.Storage.Blob.FilteredBlobResponse>
    {
        try await self.contract.findBlobsByTags(
            MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQuery(where: `where`, timeout: timeout, marker: marker, maxResults: maxResults, include: include),
            MicrosoftAzureStorageBlobContracts1.Request.FindBlobsByTagsQueryHeaders(clientRequestId: clientRequestId)
        )
    }

    public func listContainersReply(
        prefix: String? = nil,
        marker: String? = nil,
        maxResults: Int32? = nil,
        timeout: Int32? = nil,
        include: Microsoft.Azure.Storage.Blob.Joined<MicrosoftAzureStorageBlobContracts1.Request.ListContainersQuery.Include>? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.ListContainersHeaders, Microsoft.Azure.Storage.Blob.ListContainersResponse>
    {
        try await self.contract.listContainers(
            MicrosoftAzureStorageBlobContracts1.Request.ListContainersQuery(prefix: prefix, marker: marker, maxResults: maxResults, timeout: timeout, include: include),
            MicrosoftAzureStorageBlobContracts1.Request.ListContainersHeaders(clientRequestId: clientRequestId)
        )
    }

    public func getAccountInfoReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetAccountInfoQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.getAccountInfo(
            MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetAccountInfoQueryHeaders(clientRequestId: clientRequestId)
        )
    }

    public func getPropertiesReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetPropertiesQueryHeaders, Microsoft.Azure.Storage.Blob.BlobServiceProperties>
    {
        try await self.contract.getProperties(
            MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesQueryHeaders(clientRequestId: clientRequestId)
        )
    }

    public func setPropertiesReply(
        timeout: Int32? = nil,
        logging: Microsoft.Azure.Storage.Blob.Logging? = nil,
        hourMetrics: Microsoft.Azure.Storage.Blob.Metrics? = nil,
        minuteMetrics: Microsoft.Azure.Storage.Blob.Metrics? = nil,
        cors: [Microsoft.Azure.Storage.Blob.CorsRule]? = nil,
        defaultServiceVersion: String? = nil,
        deleteRetentionPolicy: Microsoft.Azure.Storage.Blob.RetentionPolicy? = nil,
        staticWebsite: Microsoft.Azure.Storage.Blob.StaticWebsite? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.SetPropertiesQueryHeaders, HTTP.Reply.Nothing> {
        try await self.contract.setProperties(
            MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQuery2(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQueryHeaders(clientRequestId: clientRequestId),
            MicrosoftAzureStorageBlobContracts1.Request.SetPropertiesQuery(
                logging: logging,
                hourMetrics: hourMetrics,
                minuteMetrics: minuteMetrics,
                cors: cors,
                defaultServiceVersion: defaultServiceVersion,
                deleteRetentionPolicy: deleteRetentionPolicy,
                staticWebsite: staticWebsite
            )
        )
    }

    public func getStatisticsReply(
        timeout: Int32? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure) -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetStatisticsHeaders, Microsoft.Azure.Storage.Blob.StorageServiceStats> {
        try await self.contract.getStatistics(
            MicrosoftAzureStorageBlobContracts1.Request.GetStatisticsQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetStatisticsHeaders(clientRequestId: clientRequestId)
        )
    }

    public func getUserDelegationKeyReply(
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        timeout: Int32? = nil,
        delegatedUserTid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        clientRequestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Microsoft.Azure.Storage.Blob.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureStorageBlobContracts.API.Reply.GetUserDelegationKeyHeaders, Microsoft.Azure.Storage.Blob.UserDelegationKey>
    {
        try await self.contract.getUserDelegationKey(
            MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKeyQuery(timeout: timeout),
            MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKeyHeaders(clientRequestId: clientRequestId),
            MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKey(start: start, expiry: expiry, delegatedUserTid: delegatedUserTid)
        )
    }
}
