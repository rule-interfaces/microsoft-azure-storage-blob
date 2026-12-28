import Byte
public import Coder
public import HTTP
public import HTTP_Router
import HTTP_Router_XML
public import IETF_RFC_9110
import XML

extension Microsoft.Azure.Storage.Blob.Failure {
    @frozen public struct Refusal: Hashable, Sendable {
        public init() {}
    }
}

extension Microsoft.Azure.Storage.Blob.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Microsoft.Azure.Storage.Blob.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Microsoft.Azure.Storage.Blob.Failure {
        guard !input.status.isSuccessful else { throw .mismatch }
        var error = Self.error(in: input.content ?? [])
        if error?.code == nil, let code = input.headers[Self.code].first?.text {
            error = error ?? .init()
            error?.code = .init(rawValue: code)
        }
        input.content = nil
        return .refused(input.status, error: error)
    }

    public func serialize(
        _ output: Microsoft.Azure.Storage.Blob.Failure,
        into buffer: inout HTTP.Router.Response
    ) throws(HTTP.Router.Error) {
        guard case .refused(let status, let error) = output else { throw .unprintable }
        buffer.status = status
        buffer.content = nil
        buffer.headers.remove(.contentType)
        guard let error else { return }
        do throws(XML.Error) {
            var content: [Byte] = []
            try Self.document.serialize(error, into: &content)
            buffer.content = content
        } catch {
            throw .unprintable
        }
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/xml")))
        if let code = error.code { buffer.headers.append(HTTP.Field(name: Self.code, value: .init(unchecked: code.description))) }
    }

    private static let code = HTTP.Field.Name(unchecked: "x-ms-error-code")

    private static func error(in content: [Byte]) -> Microsoft.Azure.Storage.Blob.StorageError? {
        guard !content.isEmpty else { return nil }
        var text = content
        do throws(XML.Error) {
            return try document.parse(&text)
        } catch {
            return nil
        }
    }

    private static var document: HTTP.Body.XML<Microsoft.Azure.Storage.Blob.StorageError> {
        .init(Microsoft.Azure.Storage.Blob.StorageError.markup, as: "Error")
    }
}
