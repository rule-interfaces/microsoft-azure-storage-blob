public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct BlobServiceProperties: Hashable, Sendable, XML.Coded {
        public var logging: Microsoft.Azure.Storage.Blob.Logging?
        public var hourMetrics: Microsoft.Azure.Storage.Blob.Metrics?
        public var minuteMetrics: Microsoft.Azure.Storage.Blob.Metrics?
        public var cors: [Microsoft.Azure.Storage.Blob.CorsRule]?
        public var defaultServiceVersion: String?
        public var deleteRetentionPolicy: Microsoft.Azure.Storage.Blob.RetentionPolicy?
        public var staticWebsite: Microsoft.Azure.Storage.Blob.StaticWebsite?

        public init(
            logging: Microsoft.Azure.Storage.Blob.Logging? = nil,
            hourMetrics: Microsoft.Azure.Storage.Blob.Metrics? = nil,
            minuteMetrics: Microsoft.Azure.Storage.Blob.Metrics? = nil,
            cors: [Microsoft.Azure.Storage.Blob.CorsRule]? = nil,
            defaultServiceVersion: String? = nil,
            deleteRetentionPolicy: Microsoft.Azure.Storage.Blob.RetentionPolicy? = nil,
            staticWebsite: Microsoft.Azure.Storage.Blob.StaticWebsite? = nil
        ) {
            self.logging = logging
            self.hourMetrics = hourMetrics
            self.minuteMetrics = minuteMetrics
            self.cors = cors
            self.defaultServiceVersion = defaultServiceVersion
            self.deleteRetentionPolicy = deleteRetentionPolicy
            self.staticWebsite = staticWebsite
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobServiceProperties {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    logging: try XML.Member("Logging", Microsoft.Azure.Storage.Blob.Logging.markup).optional(in: xml),
                    hourMetrics: try XML.Member("HourMetrics", Microsoft.Azure.Storage.Blob.Metrics.markup).optional(in: xml),
                    minuteMetrics: try XML.Member("MinuteMetrics", Microsoft.Azure.Storage.Blob.Metrics.markup).optional(in: xml),
                    cors: try XML.Member("Cors", XML.Coder.list("Cors", Microsoft.Azure.Storage.Blob.CorsRule.markup)).optional(in: xml),
                    defaultServiceVersion: try XML.Member("DefaultServiceVersion", String.markup).optional(in: xml),
                    deleteRetentionPolicy: try XML.Member("DeleteRetentionPolicy", Microsoft.Azure.Storage.Blob.RetentionPolicy.markup).optional(in: xml),
                    staticWebsite: try XML.Member("StaticWebsite", Microsoft.Azure.Storage.Blob.StaticWebsite.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Logging", Microsoft.Azure.Storage.Blob.Logging.markup).write(value.logging, into: &xml)
                try XML.Member("HourMetrics", Microsoft.Azure.Storage.Blob.Metrics.markup).write(value.hourMetrics, into: &xml)
                try XML.Member("MinuteMetrics", Microsoft.Azure.Storage.Blob.Metrics.markup).write(value.minuteMetrics, into: &xml)
                try XML.Member("Cors", XML.Coder.list("Cors", Microsoft.Azure.Storage.Blob.CorsRule.markup)).write(value.cors, into: &xml)
                try XML.Member("DefaultServiceVersion", String.markup).write(value.defaultServiceVersion, into: &xml)
                try XML.Member("DeleteRetentionPolicy", Microsoft.Azure.Storage.Blob.RetentionPolicy.markup).write(value.deleteRetentionPolicy, into: &xml)
                try XML.Member("StaticWebsite", Microsoft.Azure.Storage.Blob.StaticWebsite.markup).write(value.staticWebsite, into: &xml)
            }
        )
    }
}
