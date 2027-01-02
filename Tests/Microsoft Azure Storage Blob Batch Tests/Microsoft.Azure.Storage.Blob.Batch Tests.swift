#if Batch
    import Byte
    import HTTP
    import HTTP_Router
    import IETF_RFC_2046
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Microsoft_Azure_Storage
    import Microsoft_Azure_Storage_Blob
    import Microsoft_Azure_Storage_Blob_Batch
    import Microsoft_Azure_Storage_Blob_Types
    import Testing

    @Suite struct `Microsoft.Azure.Storage.Blob.Batch Tests` {}

    extension `Microsoft.Azure.Storage.Blob.Batch Tests` {
        static let endpoint = IETF.RFC.`3986`.URI(unchecked: "https://shop.blob.core.windows.net")

        static func deletes(_ names: [String]) -> [Microsoft.Azure.Storage.Blob.API.Call] {
            names.map { .deleteContainerBlob(container: "box", blob: $0, .init(), .init(deleteSnapshots: .include)) }
        }

        static func text(
            _ calls: [Microsoft.Azure.Storage.Blob.API.Call],
            by credential: Microsoft.Azure.Storage.Blob.Credential,
            under endpoint: IETF.RFC.`3986`.URI = endpoint
        ) throws -> String {
            let body = try Microsoft.Azure.Storage.Blob.Batch(calls).body(
                authorizedBy: credential,
                at: .init("Thu, 14 Jun 2018 16:46:54 GMT"),
                under: endpoint,
                boundary: .init("batch_1")
            )
            #expect(body.contentType.description == "multipart/mixed; boundary=batch_1")
            return String(decoding: body.bytes, as: UTF8.self)
        }

        @Test
        func `each request is a part of its own, dated and signed by the key, without a version`() throws {
            let key = try Microsoft.Azure.Storage.SharedKey(account: "shop", key: "YWNjb3VudEtleQ==")
            func signature(_ path: String) -> String {
                key.signature(
                    of: "DELETE\n\n\n\n\n\n\n\n\n\n\n\nx-ms-date:Thu, 14 Jun 2018 16:46:54 GMT\nx-ms-delete-snapshots:include\n/shop\(path)"
                )
            }
            func part(_ index: Int, _ path: String) -> String {
                "--batch_1\r\nContent-Type: application/http\r\nContent-Transfer-Encoding: binary\r\nContent-ID: \(index)\r\n\r\n"
                    + "DELETE \(path) HTTP/1.1\r\nx-ms-delete-snapshots: include\r\nContent-Length: 0\r\nx-ms-date: Thu, 14 Jun 2018 16:46:54 GMT\r\n"
                    + "Authorization: SharedKey shop:\(signature(path))\r\n\r\n\r\n"
            }
            #expect(try Self.text(Self.deletes(["a", "b c"]), by: .key(key)) == part(0, "/box/a") + part(1, "/box/b%20c") + "--batch_1--\r\n")
        }

        @Test
        func `a token and a shared access signature stand in each part, and an account's own path before the container`() throws {
            let tier = [Microsoft.Azure.Storage.Blob.API.Call.setTier(container: "box", blob: "a", .init(), .init(accessTier: .cool))]
            let begin = "--batch_1\r\nContent-Type: application/http\r\nContent-Transfer-Encoding: binary\r\nContent-ID: 0\r\n\r\n"
            #expect(
                try Self.text(tier, by: .token(.init("t-test")))
                    == begin + "PUT /box/a?comp=tier HTTP/1.1\r\nx-ms-access-tier: Cool\r\nContent-Length: 0\r\nAuthorization: Bearer t-test\r\n\r\n\r\n--batch_1--\r\n"
            )
            #expect(
                try Self.text(tier, by: .signature(.init("sv=2026-12-06&sig=abc")), under: .init(unchecked: "http://127.0.0.1:10000/shop/"))
                    == begin
                    + "PUT /shop/box/a?comp=tier&sv=2026-12-06&sig=abc HTTP/1.1\r\nx-ms-access-tier: Cool\r\nContent-Length: 0\r\n\r\n\r\n--batch_1--\r\n"
            )
        }

        @Test
        func `a batch holds 1 to 256 requests of one kind, and only those that delete or set a tier`() throws {
            #expect(throws: Microsoft.Azure.Storage.Blob.Batch.Error.empty) { try Microsoft.Azure.Storage.Blob.Batch([]) }
            _ = try Microsoft.Azure.Storage.Blob.Batch(Self.deletes((0..<256).map { "\($0)" }))
            #expect(throws: Microsoft.Azure.Storage.Blob.Batch.Error.tooMany) { try Microsoft.Azure.Storage.Blob.Batch(Self.deletes((0..<257).map { "\($0)" })) }
            let tier = Microsoft.Azure.Storage.Blob.API.Call.setTier(container: "box", blob: "a", .init(), .init(accessTier: .cool))
            #expect(throws: Microsoft.Azure.Storage.Blob.Batch.Error.mixed) { try Microsoft.Azure.Storage.Blob.Batch(Self.deletes(["a"]) + [tier]) }
            let other = Microsoft.Azure.Storage.Blob.API.Call.getTags(container: "box", blob: "a", .init(), .init())
            #expect(throws: Microsoft.Azure.Storage.Blob.Batch.Error.call) { try Microsoft.Azure.Storage.Blob.Batch([other]) }
        }

        @Test
        func `a header that holds a line break adds no header to a part`() {
            let call = Microsoft.Azure.Storage.Blob.API.Call.deleteContainerBlob(
                container: "box",
                blob: "a",
                .init(),
                .init(ifTags: "a\r\nx-ms-delete-snapshots: include")
            )
            #expect(throws: Microsoft.Azure.Storage.Blob.Batch.Error.self) { try Self.text([call], by: .token(.init("t"))) }
        }

        static let type = "multipart/mixed; boundary=batchresponse_66925647-d0cb-4109-b6d3-28efe3e1e5ed"

        static func reply(_ parts: [(id: Int?, text: String)]) -> [Byte] {
            let line = "--batchresponse_66925647-d0cb-4109-b6d3-28efe3e1e5ed"
            let written = parts.map { "\(line)\r\nContent-Type: application/http\r\n\($0.id.map { "Content-ID: \($0)\r\n" } ?? "")\r\n\($0.text)\r\n" }
            return [Byte](utf8: written.joined() + line + "--")
        }

        static let accepted = "HTTP/1.1 202 Accepted\r\nx-ms-delete-type-permanent: true\r\nx-ms-version: 2026-12-06\r\n"

        @Test
        func `each answer stands at the place of its request, and a refusal gives Microsoft's code`() throws {
            let batch = try Microsoft.Azure.Storage.Blob.Batch(Self.deletes(["a", "b", "c"]))
            let error = "<?xml version=\"1.0\" encoding=\"utf-8\"?><Error><Code>BlobNotFound</Code><Message>Gone.</Message></Error>"
            let refused = "HTTP/1.1 404 Not Here\r\nx-ms-error-code: BlobNotFound\r\nContent-Length: \(error.utf8.count)\r\nContent-Type: application/xml\r\n\r\n\(error)"
            let answers = try batch.answers(in: Self.reply([(2, Self.accepted + "\r\n"), (0, Self.accepted), (1, refused)]), as: Self.type)
            #expect(answers.count == 3)
            #expect(try answers[0].get().status == .accepted)
            #expect(try answers[2].get().status == .accepted)
            guard case .failure(.refused(let status, let found)) = answers[1] else { return #expect(Bool(false)) }
            #expect(status == .notFound)
            #expect(found?.code?.description == "BlobNotFound")
        }

        @Test
        func `an answer to the whole batch is thrown, and one that lacks a request or its boundary is unreadable`() throws {
            let batch = try Microsoft.Azure.Storage.Blob.Batch(Self.deletes(["a", "b"]))
            let refused = Self.reply([(nil, "HTTP/1.1 400 Bad\r\nx-ms-error-code: InvalidInput\r\n\r\n")])
            #expect(throws: Microsoft.Azure.Storage.Blob.Failure.refused(.badRequest, error: .init(code: .init(rawValue: "InvalidInput")))) {
                try batch.answers(in: refused, as: Self.type)
            }
            let whole = Self.reply([(0, Self.accepted), (1, Self.accepted)])
            for (content, type) in [
                (Self.reply([(0, Self.accepted)]), Self.type), (Self.reply([(0, Self.accepted), (0, Self.accepted)]), Self.type),
                (Self.reply([(0, Self.accepted), (7, Self.accepted)]), Self.type), (whole, "multipart/mixed"), ([Byte](whole.dropLast(60)), Self.type),
            ] {
                #expect(throws: Microsoft.Azure.Storage.Blob.Failure.unreadable) { try batch.answers(in: content, as: type) }
            }
            #expect(throws: Microsoft.Azure.Storage.Blob.Failure.unreadable) { try batch.answers(in: whole, as: nil) }
            #expect(try batch.answers(in: whole, as: Self.type).count == 2)
        }
    }
#endif
