public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct CorsRule: Hashable, Sendable, XML.Coded {
        public var allowedOrigins: String
        public var allowedMethods: String
        public var allowedHeaders: String
        public var exposedHeaders: String
        public var maxAgeInSeconds: Int32

        public init(allowedOrigins: String, allowedMethods: String, allowedHeaders: String, exposedHeaders: String, maxAgeInSeconds: Int32) {
            self.allowedOrigins = allowedOrigins
            self.allowedMethods = allowedMethods
            self.allowedHeaders = allowedHeaders
            self.exposedHeaders = exposedHeaders
            self.maxAgeInSeconds = maxAgeInSeconds
        }
    }
}

extension Microsoft.Azure.Storage.Blob.CorsRule {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    allowedOrigins: try XML.Member("AllowedOrigins", String.markup).required(in: xml),
                    allowedMethods: try XML.Member("AllowedMethods", String.markup).required(in: xml),
                    allowedHeaders: try XML.Member("AllowedHeaders", String.markup).required(in: xml),
                    exposedHeaders: try XML.Member("ExposedHeaders", String.markup).required(in: xml),
                    maxAgeInSeconds: try XML.Member("MaxAgeInSeconds", Int32.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("AllowedOrigins", String.markup).write(value.allowedOrigins, into: &xml)
                try XML.Member("AllowedMethods", String.markup).write(value.allowedMethods, into: &xml)
                try XML.Member("AllowedHeaders", String.markup).write(value.allowedHeaders, into: &xml)
                try XML.Member("ExposedHeaders", String.markup).write(value.exposedHeaders, into: &xml)
                try XML.Member("MaxAgeInSeconds", Int32.markup).write(value.maxAgeInSeconds, into: &xml)
            }
        )
    }
}
