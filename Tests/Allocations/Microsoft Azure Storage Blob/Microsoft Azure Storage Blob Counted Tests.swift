#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coder
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3339
    import IETF_RFC_9110
    import Microsoft_Azure_Storage_Blob
    import Testing

    extension Allocations {
        @Test
        func `The chain's calls for a delegation key forward and no more`() {
            let day = Coder::Coder.Text<IETF.RFC.`3339`.DateTime>(text: "2026-12-28T00:00:00Z")
            let info = MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKey(start: day, expiry: day)
            let api = Microsoft.Azure.Storage.Blob.API(sending: { (_: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
                HTTP.Router.Response(status: .ok, headers: [], content: [])
            })
            let service = Microsoft.Azure.Storage.Blob.Path(api)
            Self.record(
                "Microsoft.Azure.Storage.Blob.Path.getUserDelegationKey(_:_:_:)",
                within: { do { Benchmark.consume(try await api.getUserDelegationKey(.init(), .init(), info).body) } catch {} },
                {
                    do { Benchmark.consume(try await service.getUserDelegationKey(.init(), .init(), info)) } catch {}
                }
            )
            Self.record(
                "Microsoft.Azure.Storage.Blob.Path.getUserDelegationKeyReply(_:_:_:)",
                within: { do { Benchmark.consume(try await api.getUserDelegationKey(.init(), .init(), info)) } catch {} },
                {
                    do { Benchmark.consume(try await service.getUserDelegationKeyReply(.init(), .init(), info)) } catch {}
                }
            )
        }
    }
#endif
