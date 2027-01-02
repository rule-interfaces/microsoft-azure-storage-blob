#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Microsoft_Azure_Storage
    import Microsoft_Azure_Storage_Blob
    import Microsoft_Azure_Storage_Blob_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Microsoft.Azure.Storage.Blob Tests` {}

    extension `Microsoft.Azure.Storage.Blob Tests` {
        final class Record: Sendable {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])

            func network(_ response: HTTP.Router.Response) -> HTTP.Client {
                HTTP.Client.answered { [self] request in
                    asked.withLock { $0.append(request) }
                    return response
                }
            }

            func service(_ response: HTTP.Router.Response) throws -> Microsoft.Azure.Storage.Blob.Path {
                let client = Microsoft.Azure.Storage.Blob.client(
                    key: try .init(account: "shop", key: "YWNjb3VudEtleQ=="),
                    endpoint: IETF.RFC.`3986`.URI(unchecked: "https://shop.blob.core.windows.net"),
                    now: { 1_510_895_808 },
                    over: network(response)
                )
                return Microsoft.Azure.Storage.Blob.Path(Microsoft.Azure.Storage.Blob.API(over: client))
            }

            var last: HTTP.Router.Request? { asked.withLock { $0.last } }
        }

        static func headers(_ request: HTTP.Router.Request) -> [String: String] {
            Dictionary(request.headers.map { ($0.name.description.lowercased(), $0.value.text) }, uniquingKeysWith: { "\($0),\($1)" })
        }

        static func bytes(_ text: String) -> [Byte] { [Byte](utf8: text) }

        @Test
        func `an upload is one whole request: method, address, headers, signature and body`() async throws {
            let record = Record()
            let blob = try record.service(.init(status: .created)).blob("films", "2017/a film?.txt")

            try await blob.uploadBlockBlob(
                .init(),
                .init(blobContentType: "text/plain", metadata: ["maker": "coen"]),
                Self.bytes("hello")
            )

            let request = try #require(record.last)
            #expect(request.method == .put)
            #expect(request.target.reference == "https://shop.blob.core.windows.net/films/2017/a%20film%3F.txt")
            #expect(request.content == Self.bytes("hello"))
            var headers = Self.headers(request)
            let signature = headers.removeValue(forKey: "authorization")
            #expect(
                headers == [
                    "content-type": "application/octet-stream", "x-ms-blob-content-type": "text/plain", "x-ms-blob-type": "BlockBlob",
                    "x-ms-date": "Fri, 17 Nov 2017 05:16:48 GMT", "x-ms-meta-maker": "coen", "x-ms-version": "2026-12-06",
                ]
            )
            let signed = """
                PUT


                5

                application/octet-stream






                x-ms-blob-content-type:text/plain
                x-ms-blob-type:BlockBlob
                x-ms-date:Fri, 17 Nov 2017 05:16:48 GMT
                x-ms-meta-maker:coen
                x-ms-version:2026-12-06
                /shop/films/2017/a%20film%3F.txt
                """
            let key = try Microsoft.Azure.Storage.SharedKey(account: "shop", key: "YWNjb3VudEtleQ==")
            #expect(signature == "SharedKey shop:\(key.signature(of: signed))")
        }

        @Test
        func `a listing sends its query so that Microsoft's signature reads it, and gives the blobs of its reply`() async throws {
            let record = Record()
            let reply = HTTP.Router.Response(status: .ok, content: Self.bytes("\u{FEFF}<EnumerationResults ServiceEndpoint=\"a\" ContainerName=\"films\"><Blobs /></EnumerationResults>"))
            let list = try await record.service(reply).container("films").listBlobs(prefix: "a b/", include: [.metadata, .snapshots])
            #expect(list.blobs.isEmpty)

            let request = try #require(record.last)
            #expect(
                request.target.reference
                    == "https://shop.blob.core.windows.net/films?restype=container&comp=list&prefix=a%20b/&include=metadata,snapshots"
            )
            let key = try Microsoft.Azure.Storage.SharedKey(account: "shop", key: "YWNjb3VudEtleQ==")
            #expect(key.text(for: request, length: .zero).hasSuffix("/shop/films\ncomp:list\ninclude:metadata,snapshots\nprefix:a b/\nrestype:container"))
        }

        @Test
        func `a token goes as a bearer token, an account's own path stays before the container, and a call without a body sends an empty one`() async throws {
            let record = Record()
            let client = try Microsoft.Azure.Storage.Blob.client(
                token: try Microsoft.Azure.Storage.Blob.Token("t-test"),
                endpoint: IETF.RFC.`3986`.URI(unchecked: "http://127.0.0.1:10000/devstoreaccount1/"),
                over: record.network(.init(status: .created))
            )
            let service = Microsoft.Azure.Storage.Blob.Path(Microsoft.Azure.Storage.Blob.API(over: client))

            try await service.container("films").create()

            let request = try #require(record.last)
            #expect(request.target.reference == "http://127.0.0.1:10000/devstoreaccount1/films?restype=container")
            #expect(Self.headers(request)["authorization"] == "Bearer t-test")
            #expect(Self.headers(request)["x-ms-version"] == Microsoft.Azure.Storage.Blob.version)
            #expect(request.content?.isEmpty == true)
        }

        @Test
        func `a shared access signature goes behind the query of the call, and no key or token with it`() async throws {
            let record = Record()
            let client = Microsoft.Azure.Storage.Blob.client(
                signature: try .init("?sv=2026-12-06&sr=c&sp=r&sig=a%2Bb%3D"),
                endpoint: IETF.RFC.`3986`.URI(unchecked: "https://shop.blob.core.windows.net"),
                over: record.network(.init(status: .created))
            )
            try await Microsoft.Azure.Storage.Blob.Path(Microsoft.Azure.Storage.Blob.API(over: client)).container("films").create()

            let request = try #require(record.last)
            #expect(
                request.target.reference == "https://shop.blob.core.windows.net/films?restype=container&sv=2026-12-06&sr=c&sp=r&sig=a%2Bb%3D"
            )
            #expect(request.headers[.authorization].isEmpty)
        }

        @Test
        func `a date in a header is sent as HTTP writes it, and read as a moment`() async throws {
            let record = Record()
            let modified = HTTP.Field(name: .lastModified, value: .init(unchecked: "Fri, 17 Nov 2017 05:16:48 GMT"))
            let blob = try record.service(.init(status: .ok, headers: [modified])).blob("films", "a")
            let since = try IETF.RFC.`9110`.Date("Fri, 17 Nov 2017 05:16:47 GMT")

            let reply = try await blob.getPropertiesReply(ifModifiedSince: .init(since))

            #expect(Self.headers(try #require(record.last))["if-modified-since"] == "Fri, 17 Nov 2017 05:16:47 GMT")
            let read = try #require(reply.headers.lastModified?.value)
            #expect(read > since)
        }

        @Test
        func `a refusal gives its status and Microsoft's code, from the header where it has no body`() async throws {
            let code = HTTP.Field(name: .init(unchecked: "x-ms-error-code"), value: .init(unchecked: "BlobNotFound"))
            let refused = try Record().service(.init(status: .notFound, headers: [code])).blob("films", "a")
            await #expect(throws: Microsoft.Azure.Storage.Blob.Failure.refused(.notFound, error: .init(code: .init(rawValue: "BlobNotFound")))) {
                try await refused.getProperties()
            }
        }

        @Test
        func `an empty token is refused, and a token is never shown`() throws {
            #expect(throws: Microsoft.Azure.Storage.Blob.Token.Error.empty) { try Microsoft.Azure.Storage.Blob.Token("") }
            let token = try Microsoft.Azure.Storage.Blob.Token("t-test")
            var shown = ""
            dump(token, to: &shown)
            #expect(!"\(token)\(String(reflecting: token))\(shown)".contains("t-test"))
        }
    }
#endif
