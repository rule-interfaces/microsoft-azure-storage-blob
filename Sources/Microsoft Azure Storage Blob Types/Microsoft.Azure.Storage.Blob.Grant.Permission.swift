extension Microsoft.Azure.Storage.Blob.Grant {
    @frozen public enum Permission: String, Hashable, CaseIterable {
        case read = "r"
        case add = "a"
        case create = "c"
        case write = "w"
        case delete = "d"
        case deleteVersion = "x"
        case deletePermanently = "y"
        case list = "l"
        case tag = "t"
        case filter = "f"
        case move = "m"
        case execute = "e"
        case setImmutabilityPolicy = "i"
    }
}
