public import HTTP
public import IETF_RFC_5646
public import IETF_RFC_9110

extension Microsoft.Azure.Storage.Blob.Grant {
    public struct Reply: Sendable, Hashable {
        public var cacheControl: String?
        public var disposition: String?
        public var encoding: String?
        public var languages: [IETF.RFC.`5646`.Tag]
        public var type: HTTP.MediaType?

        public init(
            cacheControl: String? = nil,
            disposition: String? = nil,
            encoding: String? = nil,
            languages: [IETF.RFC.`5646`.Tag] = [],
            type: HTTP.MediaType? = nil
        ) {
            self.cacheControl = cacheControl
            self.disposition = disposition
            self.encoding = encoding
            self.languages = languages
            self.type = type
        }
    }
}

extension Microsoft.Azure.Storage.Blob.Grant.Reply {
    var fields: [(name: String, value: String)] {
        [
            (name: "rscc", value: cacheControl ?? ""), (name: "rscd", value: disposition ?? ""), (name: "rsce", value: encoding ?? ""),
            (name: "rscl", value: languages.map(\.description).joined(separator: ", ")), (name: "rsct", value: type?.description ?? ""),
        ]
    }
}
