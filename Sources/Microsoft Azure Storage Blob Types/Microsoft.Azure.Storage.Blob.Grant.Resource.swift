extension Microsoft.Azure.Storage.Blob.Grant {
    public enum Resource: Sendable, Hashable {
        case container(String)
        case blob(container: String, name: String)
        case snapshot(container: String, name: String, taken: String)
        case version(container: String, name: String, id: String)
        case directory(container: String, path: String)
    }
}

extension Microsoft.Azure.Storage.Blob.Grant.Resource {
    var letter: String {
        switch self {
        case .container: "c"
        case .blob: "b"
        case .snapshot: "bs"
        case .version: "bv"
        case .directory: "d"
        }
    }

    var moment: String {
        switch self {
        case .container, .blob, .directory: ""
        case .snapshot(_, _, let taken): taken
        case .version(_, _, let id): id
        }
    }

    var depth: String {
        guard case .directory(_, let path) = self else { return "" }
        return "\(path.split(separator: "/").count)"
    }

    func name(in account: String) -> String {
        switch self {
        case .container(let container):
            "/blob/\(account)/\(container)"

        case .blob(let container, let name), .snapshot(let container, let name, _), .version(let container, let name, _), .directory(let container, let name):
            "/blob/\(account)/\(container)/\(name)"
        }
    }
}
