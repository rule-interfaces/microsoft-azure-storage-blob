#if Batch
    import Byte
    public import HTTP
    public import HTTP_Router
    import HTTP_Router_Interface
    public import IETF_RFC_2046
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    import IETF_RFC_9112
    public import Microsoft_Azure_Storage_Blob

    extension Microsoft.Azure.Storage.Blob {
        public struct Batch: Sendable, Hashable {
            let requests: [HTTP.Router.Request]

            public init(_ calls: [Microsoft.Azure.Storage.Blob.API.Call]) throws(Error) {
                guard !calls.isEmpty else { throw .empty }
                guard calls.count <= 256 else { throw .tooMany }
                requests = try calls.map { call throws(Error) in try Self.request(of: call) }
                guard requests.allSatisfy({ $0.method == requests[0].method }) else { throw .mixed }
            }
        }
    }

    extension Microsoft.Azure.Storage.Blob.Batch {
        private static func request(of call: Microsoft.Azure.Storage.Blob.API.Call) throws(Error) -> HTTP.Router.Request {
            switch call {
            case .deleteContainerBlob, .setTier:
                do throws(HTTP.Router.Error) {
                    return try Microsoft.Azure.Storage.Blob.API.router.request(for: call)
                } catch {
                    throw .call
                }

            default: throw .call
            }
        }

        private static func part(
            _ request: HTTP.Router.Request,
            by credential: Microsoft.Azure.Storage.Blob.Credential,
            at date: IETF.RFC.`9110`.Date,
            under endpoint: IETF.RFC.`3986`.URI
        ) throws(Error) -> [Byte] {
            guard case .origin(let path, let query) = request.target else { throw .address }
            var request = request
            do throws(IETF.RFC.`3986`.URI.Path.Error) {
                request.target = .origin(path: try endpoint.joining(path), query: query)
            } catch {
                throw .address
            }
            request.headers.append(HTTP.Field(name: .contentLength, value: .init(unchecked: "0")))
            request = try credential.authorizing(request, at: date)
            do throws(IETF.RFC.`9112`.Message.Error) {
                return try [Byte](enclosing: request)
            } catch {
                throw .message(error)
            }
        }

        private static func fields(_ index: Int) -> [IETF.RFC.`2046`.Entity.Field] {
            [("Content-Type", "application/http"), ("Content-Transfer-Encoding", "binary"), ("Content-ID", "\(index)")]
                .map { .init(name: $0.0, value: [Byte](utf8: $0.1)) }
        }

        public func body(
            authorizedBy credential: Microsoft.Azure.Storage.Blob.Credential,
            at date: IETF.RFC.`9110`.Date,
            under endpoint: IETF.RFC.`3986`.URI,
            boundary: IETF.RFC.`2046`.Boundary = .random()
        ) throws(Error) -> HTTP.Body.Media {
            var writer = IETF.RFC.`2046`.Multipart.Writer(boundary: boundary)
            var content: [Byte] = []
            let parts = try requests.map { request throws(Error) in try Self.part(request, by: credential, at: date, under: endpoint) }
            let type: HTTP.MediaType
            do {
                for (index, part) in zip(0..., parts) {
                    try writer.write(.fields(Self.fields(index)), into: &content)
                    try writer.write(.content(part[...]), into: &content)
                    try writer.write(.partEnd, into: &content)
                }
                try writer.write(.end, into: &content)
                type = try HTTP.MediaType("multipart/mixed; boundary=\"\(boundary)\"")
            } catch {
                throw .boundary
            }
            return HTTP.Body.Media(content, as: type)
        }
    }
#endif
