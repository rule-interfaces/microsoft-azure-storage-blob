public import Microsoft_Azure_Storage

extension Microsoft.Azure.Storage.Blob {
    public struct Grant: Sendable, Hashable {
        public var resource: Resource
        public var permissions: Set<Permission>
        public var terms: Microsoft.Azure.Storage.SharedAccessSignature.Terms
        public var policy: String?
        public var reply: Reply

        public init(
            _ resource: Resource,
            permissions: Set<Permission>,
            terms: Microsoft.Azure.Storage.SharedAccessSignature.Terms,
            policy: String? = nil,
            reply: Reply = .init()
        ) {
            self.resource = resource
            self.permissions = permissions
            self.terms = terms
            self.policy = policy
            self.reply = reply
        }
    }
}

extension Microsoft.Azure.Storage.Blob.Grant {
    public func text(for account: String) throws(Microsoft.Azure.Storage.SharedAccessSignature.Error) -> String {
        try Microsoft.Azure.Storage.SharedAccessSignature.text(of: lines(for: account))
    }

    var letters: String { Permission.allCases.filter(permissions.contains).map(\.rawValue).joined() }

    func lines(for account: String) throws(Microsoft.Azure.Storage.SharedAccessSignature.Error) -> [String] {
        if policy == nil {
            guard !permissions.isEmpty else { throw .permissions }
            guard terms.expiry != nil else { throw .expiry }
        }
        return opening(for: account) + [policy ?? ""] + middle + reply.fields.map(\.value)
    }

    func opening(for account: String) -> [String] {
        [letters, value(of: "st"), value(of: "se"), resource.name(in: account)]
    }

    var middle: [String] {
        [
            value(of: "sip"), value(of: "spr"), Microsoft.Azure.Storage.SharedAccessSignature.version, resource.letter, resource.moment,
            value(of: "ses"),
        ]
    }

    var fields: [(name: String, value: String)] {
        [
            (name: "sv", value: Microsoft.Azure.Storage.SharedAccessSignature.version), (name: "sr", value: resource.letter),
            (name: "sdd", value: resource.depth), (name: "sp", value: letters),
        ] + terms.fields + reply.fields
    }

    private func value(of name: String) -> String { terms.fields.first { $0.name == name }?.value ?? "" }
}

extension Microsoft.Azure.Storage.SharedAccessSignature {
    public init(_ grant: Microsoft.Azure.Storage.Blob.Grant, by key: Microsoft.Azure.Storage.SharedKey) throws(Error) {
        try self.init(signing: grant.lines(for: key.account), as: grant.fields + [(name: "si", value: grant.policy ?? "")], by: key)
    }
}
