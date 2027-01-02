public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct Logging: Hashable, Sendable, XML.Coded {
        public var version: String
        public var delete: Bool
        public var read: Bool
        public var write: Bool
        public var retentionPolicy: Microsoft.Azure.Storage.Blob.RetentionPolicy

        public init(version: String, delete: Bool, read: Bool, write: Bool, retentionPolicy: Microsoft.Azure.Storage.Blob.RetentionPolicy) {
            self.version = version
            self.delete = delete
            self.read = read
            self.write = write
            self.retentionPolicy = retentionPolicy
        }
    }
}

extension Microsoft.Azure.Storage.Blob.Logging {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    version: try XML.Member("Version", String.markup).required(in: xml),
                    delete: try XML.Member("Delete", Bool.markup).required(in: xml),
                    read: try XML.Member("Read", Bool.markup).required(in: xml),
                    write: try XML.Member("Write", Bool.markup).required(in: xml),
                    retentionPolicy: try XML.Member("RetentionPolicy", Microsoft.Azure.Storage.Blob.RetentionPolicy.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Version", String.markup).write(value.version, into: &xml)
                try XML.Member("Delete", Bool.markup).write(value.delete, into: &xml)
                try XML.Member("Read", Bool.markup).write(value.read, into: &xml)
                try XML.Member("Write", Bool.markup).write(value.write, into: &xml)
                try XML.Member("RetentionPolicy", Microsoft.Azure.Storage.Blob.RetentionPolicy.markup).write(value.retentionPolicy, into: &xml)
            }
        )
    }
}
