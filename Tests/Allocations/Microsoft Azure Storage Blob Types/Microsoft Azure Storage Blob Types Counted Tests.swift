#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coder
    import IETF_RFC_3339
    import IETF_RFC_4648
    import IETF_RFC_9562
    import Microsoft_Azure_Storage_Blob_Types
    import Testing

    extension Allocations {
        @Test
        func `A delegation key keeps what it is given`() {
            let day = Coder::Coder.Text<IETF.RFC.`3339`.DateTime>(text: "2026-12-28T00:00:00Z")
            let id = Coder::Coder.Text<IETF.RFC.`9562`.UUID>(text: "00000000-0000-0000-0000-000000000001")
            let value = IETF.RFC.`4648`.Base64.Bytes(bytes: [])
            Self.record(
                "Microsoft.Azure.Storage.Blob.UserDelegationKey.init(signedOid:signedTid:signedStart:signedExpiry:signedService:signedVersion:value:signedDelegatedUserTid:)",
                expected: 0
            ) {
                Benchmark.consume(
                    Microsoft.Azure.Storage.Blob.UserDelegationKey(
                        signedOid: id,
                        signedTid: id,
                        signedStart: day,
                        signedExpiry: day,
                        signedService: "b",
                        signedVersion: "v",
                        value: value
                    )
                )
            }
            let key = Microsoft.Azure.Storage.Blob.UserDelegationKey(
                signedOid: id,
                signedTid: id,
                signedStart: day,
                signedExpiry: day,
                signedService: "b",
                signedVersion: "v",
                value: value
            )
            // CEILING: the library's three and the list of children, and the values among those children that are too large to stand in place.
            Self.record("Microsoft.Azure.Storage.Blob.UserDelegationKey.customMirror", expected: 9) { Benchmark.consume(key.customMirror) }
        }
    }
#endif
