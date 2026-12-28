public import IETF_RFC_9110

extension Microsoft.Azure.Storage.Blob {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, error: StorageError?)
        case unreachable
        case unreadable
    }
}
