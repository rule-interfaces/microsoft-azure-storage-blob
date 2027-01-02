#if Batch
    import HTTP
    import HTTP_Router
    import IETF_RFC_9110
    public import Microsoft_Azure_Storage
    public import Microsoft_Azure_Storage_Blob

    extension Microsoft.Azure.Storage.Blob {
        public enum Credential: Sendable, Hashable {
            case key(Microsoft.Azure.Storage.SharedKey)
            case token(Microsoft.Azure.Storage.Blob.Token)
            case signature(Microsoft.Azure.Storage.SharedAccessSignature)
        }
    }

    extension Microsoft.Azure.Storage.Blob.Credential {
        func authorizing(_ request: HTTP.Router.Request, at date: IETF.RFC.`9110`.Date) throws(Microsoft.Azure.Storage.Blob.Batch.Error) -> HTTP.Router.Request {
            switch self {
            case .key(let key):
                return key.signed(request, length: .zero, at: date)

            case .token(let token):
                var request = request
                do throws(HTTP.Field.Error) {
                    request.headers.append(HTTP.Field(name: .authorization, value: try .init("Bearer \(token.text)")))
                } catch {
                    throw .credential
                }
                return request

            case .signature(let signature):
                var request = request
                do throws(Microsoft.Azure.Storage.SharedAccessSignature.Error) {
                    request.target = try signature.authorizing(request.target)
                } catch {
                    throw .credential
                }
                return request
            }
        }
    }
#endif
