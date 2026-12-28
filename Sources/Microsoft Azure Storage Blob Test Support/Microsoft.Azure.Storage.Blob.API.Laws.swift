public import Microsoft_Azure_Storage_Blob

extension Microsoft.Azure.Storage.Blob.API {
    public enum Laws {}
}

extension Microsoft.Azure.Storage.Blob.API.Laws {
    public static func reads(_ call: Microsoft.Azure.Storage.Blob.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Microsoft.Azure.Storage.Blob.API.router)
    }
}
