public import Microsoft_Azure_Storage

extension Microsoft.Azure.Storage.Blob.Grant {
    @frozen public enum Error: Swift.Error, Hashable {
        case key(Microsoft.Azure.Storage.SharedKey.Error)
        case signature(Microsoft.Azure.Storage.SharedAccessSignature.Error)
    }
}
