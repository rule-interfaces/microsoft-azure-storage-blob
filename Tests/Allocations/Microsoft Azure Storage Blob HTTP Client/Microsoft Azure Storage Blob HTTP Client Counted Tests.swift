#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Microsoft_Azure_Storage
    import Microsoft_Azure_Storage_Blob
    import Microsoft_Azure_Storage_Blob_HTTP_Client
    import Testing

    extension Allocations {
        // CEILING: a client is closures over the client it goes through, and each of these has two steps.
        @Test
        func `Client with a key or a token`() throws {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let endpoint = IETF.RFC.`3986`.URI(unchecked: "https://shop.blob.core.windows.net")
            let key = try Microsoft.Azure.Storage.SharedKey(account: "shop", key: "YWNjb3VudEtleQ==")
            Self.record("Microsoft.Azure.Storage.Blob.client(key:endpoint:now:over:)", expected: 8) {
                Benchmark.consume(Microsoft.Azure.Storage.Blob.client(key: key, endpoint: endpoint, now: { 0 }, over: network))
            }
            let token = try Microsoft.Azure.Storage.Blob.Token("token")
            Self.record("Microsoft.Azure.Storage.Blob.client(token:endpoint:over:)", expected: 8) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Microsoft.Azure.Storage.Blob.client(token: token, endpoint: endpoint, over: network))
                } catch {}
            }
        }
    }
#endif
