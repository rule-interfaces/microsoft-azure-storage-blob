extension Microsoft.Azure.Storage.Blob {
    public struct Token: Sendable, Equatable {
        package let text: String

        public init(_ text: String) throws(Microsoft.Azure.Storage.Blob.Token.Error) {
            guard !text.isEmpty else { throw .empty }
            self.text = text
        }
    }
}

extension Microsoft.Azure.Storage.Blob.Token: CustomStringConvertible, CustomDebugStringConvertible, CustomReflectable {
    public var description: String { "Microsoft.Azure.Storage.Blob.Token(redacted)" }

    public var debugDescription: String { description }

    public var customMirror: Mirror { Mirror(self, children: [], displayStyle: .struct) }
}

extension Microsoft.Azure.Storage.Blob.Token: Swift.Hashable {}
