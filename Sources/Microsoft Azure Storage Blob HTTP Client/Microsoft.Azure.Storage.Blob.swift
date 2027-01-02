#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import Microsoft_Azure_Storage
    public import Microsoft_Azure_Storage_Blob
    import Microsoft_Azure_Storage_HTTP_Client

    extension Microsoft.Azure.Storage.Blob {
        public static let version = "2026-12-06"

        public static func client(
            key: Microsoft.Azure.Storage.SharedKey,
            endpoint: IETF.RFC.`3986`.URI,
            now: @escaping @Sendable () -> Int,
            over client: HTTP.Client
        ) -> HTTP.Client {
            placed(client.signed(by: key, now: now), at: endpoint)
        }

        public static func client(
            token: Microsoft.Azure.Storage.Blob.Token,
            endpoint: IETF.RFC.`3986`.URI,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try placed(client.bearer(token: token.text), at: endpoint)
        }

        public static func client(
            signature: Microsoft.Azure.Storage.SharedAccessSignature,
            endpoint: IETF.RFC.`3986`.URI,
            over client: HTTP.Client
        ) -> HTTP.Client {
            placed(client.authorized(by: signature), at: endpoint)
        }

        private static func placed(_ client: HTTP.Client, at endpoint: IETF.RFC.`3986`.URI) -> HTTP.Client {
            client.prepared(knowing: { request, presence throws(HTTP.Client.Error) in
                guard case .origin(let path, let query) = request.target else { throw .malformed }
                var request = request
                do {
                    request.target = .resource(try endpoint.settingPath(endpoint.joining(path)).settingQuery(query))
                } catch {
                    throw .malformed
                }
                let name = HTTP.Field.Name(unchecked: "x-ms-version")
                request.headers.remove(name)
                request.headers.append(HTTP.Field(name: name, value: .init(unchecked: version)))
                if presence == .absent, request.method == .put { request.content = [] }
                return request
            })
        }
    }
#endif
