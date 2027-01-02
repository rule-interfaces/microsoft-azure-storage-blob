#if Batch
    public import Byte
    public import HTTP
    public import HTTP_Router
    import IETF_RFC_2046
    import IETF_RFC_9110
    import IETF_RFC_9112
    public import Microsoft_Azure_Storage_Blob
    public import Microsoft_Azure_Storage_Blob_Types

    extension Microsoft.Azure.Storage.Blob.Batch {
        public typealias Answer = Swift.Result<HTTP.Router.Response, Microsoft.Azure.Storage.Blob.Failure>

        public func answers(in content: [Byte], as type: String?) throws(Microsoft.Azure.Storage.Blob.Failure) -> [Answer] {
            var found: [Int: Answer] = [:]
            for part in try Self.parts(of: content, as: type) {
                let answer = try answer(in: part.content)
                guard let id = part.fields.first(where: { $0.name.lowercased() == "content-id" }) else {
                    _ = try answer.get()
                    throw .unreadable
                }
                let text = String(decoding: id.value, as: UTF8.self)
                guard let index = Int(text.filter { $0 != " " }), requests.indices.contains(index), found[index] == nil else { throw .unreadable }
                found[index] = answer
            }
            return try requests.indices.map { index throws(Microsoft.Azure.Storage.Blob.Failure) in
                guard let answer = found[index] else { throw .unreadable }
                return answer
            }
        }

        private func answer(in content: [Byte]) throws(Microsoft.Azure.Storage.Blob.Failure) -> Answer {
            let blank = [Byte](utf8: "\r\n\r\n")
            var rest = (content.contains(blank) ? content : content + [Byte](utf8: "\r\n"))[...]
            var response: HTTP.Router.Response
            do {
                response = try HTTP.Router.Response(enclosed: &rest, answering: requests[0].method)
            } catch {
                throw .unreadable
            }
            guard !response.status.isSuccessful else { return .success(response) }
            do throws(HTTP.Router.Error) {
                return .failure(try Microsoft.Azure.Storage.Blob.Failure.Refusal().parse(&response))
            } catch {
                throw .unreadable
            }
        }

        private static func parts(
            of content: [Byte],
            as type: String?
        ) throws(Microsoft.Azure.Storage.Blob.Failure) -> [(fields: [IETF.RFC.`2046`.Entity.Field], content: [Byte])] {
            var parts: [(fields: [IETF.RFC.`2046`.Entity.Field], content: [Byte])] = []
            do {
                let parameters = try HTTP.MediaType(type ?? "").parameters
                guard let boundary = parameters.first(where: { $0.name.description.lowercased() == "boundary" }) else {
                    throw Microsoft.Azure.Storage.Blob.Failure.unreadable
                }
                var reader = IETF.RFC.`2046`.Multipart.Reader(received: .init(boundary.value))
                reader.append(content)
                reader.finish()
                var part: (fields: [IETF.RFC.`2046`.Entity.Field], content: [Byte]) = ([], [])
                while let event = try reader.next() {
                    switch event {
                    case .fields(let fields): part = (fields, [])
                    case .content(let bytes): part.content += bytes
                    case .partEnd: parts.append(part)
                    case .end: break
                    }
                }
            } catch {
                throw .unreadable
            }
            return parts
        }
    }
#endif
