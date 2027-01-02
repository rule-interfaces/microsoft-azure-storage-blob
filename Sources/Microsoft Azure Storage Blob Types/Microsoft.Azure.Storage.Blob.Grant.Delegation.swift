public import Microsoft_Azure_Storage

extension Microsoft.Azure.Storage.Blob.Grant {
    public struct Delegation: Sendable, Hashable {
        public var agent: String?
        public var correlation: String?
        public var user: String?
        public var headers: [String: String]
        public var query: [String: String]

        public init(
            agent: String? = nil,
            correlation: String? = nil,
            user: String? = nil,
            headers: [String: String] = [:],
            query: [String: String] = [:]
        ) {
            self.agent = agent
            self.correlation = correlation
            self.user = user
            self.headers = headers
            self.query = query
        }
    }
}

extension Microsoft.Azure.Storage.Blob.Grant.Delegation {
    static func lines(of entries: [String: String]) -> [String] {
        entries.sorted { $0.key < $1.key }.map { "\($0.key):\($0.value)" }
    }

    static func names(of entries: [String: String]) -> String { entries.keys.sorted().joined(separator: ",") }

    var fields: [(name: String, value: String)] {
        [
            (name: "saoid", value: agent ?? ""), (name: "scid", value: correlation ?? ""), (name: "sduoid", value: user ?? ""),
            (name: "srh", value: Self.names(of: headers)), (name: "srq", value: Self.names(of: query)),
        ]
    }
}

extension Microsoft.Azure.Storage.Blob.UserDelegationKey {
    var lines: [String] { [signedOid.text, signedTid.text, signedStart.text, signedExpiry.text, signedService, signedVersion] }

    var fields: [(name: String, value: String)] {
        zip(["skoid", "sktid", "skt", "ske", "sks", "skv"], lines).map { (name: $0, value: $1) } + [(name: "skdutid", value: signedDelegatedUserTid?.text ?? "")]
    }
}

extension Microsoft.Azure.Storage.Blob.Grant {
    public func text(
        for account: String,
        by key: Microsoft.Azure.Storage.Blob.UserDelegationKey,
        to delegation: Delegation = .init()
    ) throws(Microsoft.Azure.Storage.SharedAccessSignature.Error) -> String {
        try Microsoft.Azure.Storage.SharedAccessSignature.text(of: lines(for: account, by: key, to: delegation))
    }

    func lines(
        for account: String,
        by key: Microsoft.Azure.Storage.Blob.UserDelegationKey,
        to delegation: Delegation
    ) throws(Microsoft.Azure.Storage.SharedAccessSignature.Error) -> [String] {
        guard policy == nil else { throw .identifier }
        guard !permissions.isEmpty else { throw .permissions }
        guard terms.expiry != nil else { throw .expiry }
        let headers = Delegation.lines(of: delegation.headers)
        let query = Delegation.lines(of: delegation.query)
        return opening(for: account) + key.lines
            + [delegation.agent ?? "", "", delegation.correlation ?? "", key.signedDelegatedUserTid?.text ?? "", delegation.user ?? ""]
            + middle + headers + [""] + (query.isEmpty ? [] : [""]) + (query.isEmpty ? [""] : query) + reply.fields.map(\.value)
    }
}

extension Microsoft.Azure.Storage.SharedAccessSignature {
    public init(
        _ grant: Microsoft.Azure.Storage.Blob.Grant,
        of account: String,
        by key: Microsoft.Azure.Storage.Blob.UserDelegationKey,
        to delegation: Microsoft.Azure.Storage.Blob.Grant.Delegation = .init()
    ) throws(Microsoft.Azure.Storage.Blob.Grant.Error) {
        let signer: Microsoft.Azure.Storage.SharedKey
        do throws(Microsoft.Azure.Storage.SharedKey.Error) {
            signer = try Microsoft.Azure.Storage.SharedKey(account: account, key: key.value.text)
        } catch {
            throw .key(error)
        }
        do throws(Error) {
            try self.init(signing: grant.lines(for: account, by: key, to: delegation), as: grant.fields + key.fields + delegation.fields, by: signer)
        } catch {
            throw .signature(error)
        }
    }
}
