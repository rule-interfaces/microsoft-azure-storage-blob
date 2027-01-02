import Byte
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
import HTTP
import IETF_RFC_3339
import IETF_RFC_3986
import IETF_RFC_4648
import IETF_RFC_5646
import IETF_RFC_9110
import Microsoft_Azure_Storage
import Microsoft_Azure_Storage_Blob_Types
import Testing

@Suite struct `Microsoft.Azure.Storage.Blob.Grant Tests` {}

extension `Microsoft.Azure.Storage.Blob.Grant Tests` {
    static let version = Microsoft.Azure.Storage.SharedAccessSignature.version

    static let moment = "2017-01-01T00:00:00Z"

    static let blob = Microsoft.Azure.Storage.Blob.Grant.Resource.blob(container: "containerName", name: "blobName")

    static func grant(
        _ resource: Microsoft.Azure.Storage.Blob.Grant.Resource = blob,
        from start: String? = nil,
        transport: Microsoft.Azure.Storage.SharedAccessSignature.Transport? = nil,
        encryptionScope: String? = nil,
        policy: String? = nil,
        reply: Microsoft.Azure.Storage.Blob.Grant.Reply = .init()
    ) throws -> Microsoft.Azure.Storage.Blob.Grant {
        let terms = try Microsoft.Azure.Storage.SharedAccessSignature.Terms(
            start: start.map { text in try .init(text) },
            expiry: .init(moment),
            transport: transport,
            encryptionScope: encryptionScope
        )
        return .init(resource, permissions: [.read], terms: terms, policy: policy, reply: reply)
    }

    @Test
    func `a grant by the account's key is signed over the lines of the test of Microsoft's Java library`() throws {
        let begin = "r\n\n\(Self.moment)\n/blob/shop/containerName/blobName\n"
        let version = Self.version
        #expect(
            try Self.grant(from: Self.moment).text(for: "shop")
                == "r\n\(Self.moment)\n\(Self.moment)\n/blob/shop/containerName/blobName\n\n\n\n\(version)\nb\n\n\n\n\n\n\n"
        )
        #expect(try Self.grant(policy: "id").text(for: "shop") == begin + "id\n\n\n\(version)\nb\n\n\n\n\n\n\n")
        #expect(try Self.grant(transport: .https).text(for: "shop") == begin + "\n\nhttps\n\(version)\nb\n\n\n\n\n\n\n")
        #expect(
            try Self.grant(.snapshot(container: "containerName", name: "blobName", taken: "snapId")).text(for: "shop")
                == begin + "\n\n\n\(version)\nbs\nsnapId\n\n\n\n\n\n"
        )
        #expect(
            try Self.grant(.version(container: "containerName", name: "blobName", id: "versionId")).text(for: "shop")
                == begin + "\n\n\n\(version)\nbv\nversionId\n\n\n\n\n\n"
        )
        #expect(try Self.grant(encryptionScope: "encryptionScope").text(for: "shop") == begin + "\n\n\n\(version)\nb\n\nencryptionScope\n\n\n\n\n")
        #expect(try Self.grant(reply: .init(cacheControl: "control")).text(for: "shop") == begin + "\n\n\n\(version)\nb\n\n\ncontrol\n\n\n\n")
        #expect(try Self.grant(reply: .init(disposition: "disposition")).text(for: "shop") == begin + "\n\n\n\(version)\nb\n\n\n\ndisposition\n\n\n")
        #expect(try Self.grant(reply: .init(encoding: "encoding")).text(for: "shop") == begin + "\n\n\n\(version)\nb\n\n\n\n\nencoding\n\n")
        #expect(try Self.grant(reply: .init(languages: [.init("nl"), .init("en-GB")])).text(for: "shop") == begin + "\n\n\n\(version)\nb\n\n\n\n\n\nnl, en-GB\n")
        #expect(try Self.grant(reply: .init(type: .init("text/plain"))).text(for: "shop") == begin + "\n\n\n\(version)\nb\n\n\n\n\n\n\ntext/plain")
    }

    @Test
    func `a container and a directory are named as in the same test, and a directory tells its depth`() throws {
        #expect(
            try Self.grant(.container("c")).text(for: "shop") == "r\n\n\(Self.moment)\n/blob/shop/c\n\n\n\n\(Self.version)\nc\n\n\n\n\n\n\n"
        )
        let directory = try Self.grant(.directory(container: "c", path: "foo/bar/hello"))
        #expect(
            try directory.text(for: "shop") == "r\n\n\(Self.moment)\n/blob/shop/c/foo/bar/hello\n\n\n\n\(Self.version)\nd\n\n\n\n\n\n\n"
        )
        let key = try Microsoft.Azure.Storage.SharedKey(account: "shop", key: "YWNjb3VudEtleQ==")
        let fields = try Microsoft.Azure.Storage.SharedAccessSignature(directory, by: key).query.parameters
        #expect(fields.first { $0.key == "sdd" }?.value == "3")
        #expect(fields.first { $0.key == "sr" }?.value == "d")
    }

    static func key(tenant: String? = nil) -> Microsoft.Azure.Storage.Blob.UserDelegationKey {
        .init(
            signedOid: .init(text: "11111111-1111-1111-1111-111111111111"),
            signedTid: .init(text: "22222222-2222-2222-2222-222222222222"),
            signedStart: .init(text: "2018-01-01T00:00:00Z"),
            signedExpiry: .init(text: "2018-01-01T00:00:00Z"),
            signedService: "b",
            signedVersion: "2018-06-17",
            value: .init(bytes: [Byte(1), Byte(2), Byte(3)]),
            signedDelegatedUserTid: tenant.map { .init(text: $0) }
        )
    }

    static let opening = """
        r

        2017-01-01T00:00:00Z
        /blob/shop/containerName/blobName
        11111111-1111-1111-1111-111111111111
        22222222-2222-2222-2222-222222222222
        2018-01-01T00:00:00Z
        2018-01-01T00:00:00Z
        b
        2018-06-17

        """

    @Test
    func `a grant by a user's key is signed over the lines of the test of Microsoft's Java library`() throws {
        let grant = try Self.grant()
        #expect(try grant.text(for: "shop", by: Self.key()) == Self.opening + "\n\n\n\n\n\n\n\(Self.version)\nb\n\n\n\n\n\n\n\n\n")
        #expect(
            try grant.text(for: "shop", by: Self.key(tenant: "tenant"), to: .init(agent: "agent", correlation: "cid", user: "user"))
                == Self.opening + "agent\n\ncid\ntenant\nuser\n\n\n\(Self.version)\nb\n\n\n\n\n\n\n\n\n"
        )
        let delegation = Microsoft.Azure.Storage.Blob.Grant.Delegation(
            headers: ["x-ms-source-if-match": "etag", "x-ms-encryption-key-sha256": "hashvalue"],
            query: ["comp": "blocklist", "blockid": "blockidvalue"]
        )
        #expect(
            try grant.text(for: "shop", by: Self.key(), to: delegation)
                == Self.opening + "\n\n\n\n\n\n\n\(Self.version)\nb\n\n\nx-ms-encryption-key-sha256:hashvalue\n"
                + "x-ms-source-if-match:etag\n\n\nblockid:blockidvalue\ncomp:blocklist\n\n\n\n\n"
        )
    }

    @Test
    func `a user's key signs as an account's does, and its query names the key and the headers it binds`() throws {
        let delegation = Microsoft.Azure.Storage.Blob.Grant.Delegation(headers: ["b": "1", "a": "2"])
        let grant = try Self.grant()
        let signature = try Microsoft.Azure.Storage.SharedAccessSignature(grant, of: "shop", by: Self.key(), to: delegation)
        let signer = try Microsoft.Azure.Storage.SharedKey(account: "shop", key: "AQID")
        let expected = try Microsoft.Azure.Storage.SharedAccessSignature(
            signing: [grant.text(for: "shop", by: Self.key(), to: delegation)].flatMap { $0.split(separator: "\n", omittingEmptySubsequences: false).map(String.init) },
            as: [],
            by: signer
        )
        let fields = Dictionary(signature.query.parameters.map { ($0.key, $0.value ?? "") }, uniquingKeysWith: { first, _ in first })
        #expect(fields["sig"] == expected.query.parameters.first?.value)
        #expect(fields["skoid"] == "11111111-1111-1111-1111-111111111111")
        #expect(fields["ske"] == "2018-01-01T00%3A00%3A00Z")
        #expect(fields["srh"] == "a%2Cb")
        #expect(fields["skdutid"] == nil)
    }

    @Test
    func `a stored policy may state the moments and the permissions, but not for a user's key`() throws {
        let policy = try Microsoft.Azure.Storage.Blob.Grant(.container("c"), permissions: [], terms: .init(expiry: nil), policy: "id")
        let key = try Microsoft.Azure.Storage.SharedKey(account: "shop", key: "YWNjb3VudEtleQ==")
        let names = try Microsoft.Azure.Storage.SharedAccessSignature(policy, by: key).query.parameters.map(\.key)
        #expect(names == ["sv", "sr", "si", "sig"])
        #expect(throws: Microsoft.Azure.Storage.SharedAccessSignature.Error.identifier) { try policy.text(for: "shop", by: Self.key()) }
        var open = policy
        open.policy = nil
        #expect(throws: Microsoft.Azure.Storage.SharedAccessSignature.Error.permissions) { try open.text(for: "shop") }
        open.permissions = [.read]
        #expect(throws: Microsoft.Azure.Storage.SharedAccessSignature.Error.expiry) { try open.text(for: "shop") }
        open = try Self.grant(.blob(container: "c", name: "a\nb"))
        #expect(throws: Microsoft.Azure.Storage.SharedAccessSignature.Error.lineBreak) { try open.text(for: "shop") }
    }
}
