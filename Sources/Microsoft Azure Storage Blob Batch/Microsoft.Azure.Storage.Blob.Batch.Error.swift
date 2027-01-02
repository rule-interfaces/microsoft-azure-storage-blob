#if Batch
    public import IETF_RFC_9112
    public import Microsoft_Azure_Storage_Blob

    extension Microsoft.Azure.Storage.Blob.Batch {
        @frozen public enum Error: Swift.Error, Hashable {
            case empty
            case tooMany
            case call
            case mixed
            case address
            case boundary
            case credential
            case message(IETF.RFC.`9112`.Message.Error)
        }
    }
#endif
