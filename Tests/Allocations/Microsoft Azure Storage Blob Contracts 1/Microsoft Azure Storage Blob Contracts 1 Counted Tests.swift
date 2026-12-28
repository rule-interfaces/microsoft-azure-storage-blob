#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coder
    import IETF_RFC_3339
    import Microsoft_Azure_Storage_Blob_Contracts_1
    import Microsoft_Azure_Storage_Blob_Types
    import Testing

    extension Allocations {
        // CEILING: a mirror that reads its children from the value makes the library's three and the list of children;
        // the text of a value that prints as more than fifteen bytes makes one more.
        @Test
        func `Mirrors that hide a customer's key`() {
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlHeaders.Values(copySource: "").customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.AppendBlockFromUrlHeaders(copySource: "").customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.AppendBlockHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.AppendBlockHeaders.Values().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.AppendBlockHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.AppendBlockHeaders().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.ClearPagesHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.ClearPagesHeaders.Values(range: "").customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.ClearPagesHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.ClearPagesHeaders(range: "").customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.Values().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.CommitBlockListHeaders().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.Values(copySource: "").customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.CopyFromUrlHeaders(copySource: "").customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders.Values().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.CreateAppendBlobHeaders().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.Values(blobContentLength: 0).customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.CreatePageBlobHeaders(blobContentLength: 0).customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotHeaders.Values().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.CreateSnapshotHeaders().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.DownloadHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.DownloadHeaders.Values().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.DownloadHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.DownloadHeaders().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.GetLayoutHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.GetLayoutHeaders.Values().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.GetLayoutHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.GetLayoutHeaders().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobHeaders.Values().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.GetPropertiesContainerBlobHeaders().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.QueryHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.QueryHeaders.Values().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.QueryHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.QueryHeaders().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.ResizeHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.ResizeHeaders.Values(blobContentLength: 0).customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.ResizeHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.ResizeHeaders(blobContentLength: 0).customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobHeaders.Values().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.SetMetadataContainerBlobHeaders().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlHeaders.Values(copySource: "").customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.StageBlockFromUrlHeaders(copySource: "").customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.StageBlockHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.StageBlockHeaders.Values().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.StageBlockHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.StageBlockHeaders().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.Values(copySource: "").customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobFromUrlHeaders(copySource: "").customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.Values().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.UploadBlockBlobHeaders().customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders.Values(copySource: "", sourceRange: "", range: "").customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.UploadPagesFromUrlHeaders(copySource: "", sourceRange: "", range: "").customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders.Values(range: "").customMirror)
            }
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders.customMirror", expected: 5) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.UploadPagesHeaders(range: "").customMirror)
            }
        }

        @Test
        func `The request for a delegation key keeps what it is given`() {
            let day = Coder::Coder.Text<IETF.RFC.`3339`.DateTime>(text: "2026-12-28T00:00:00Z")
            Self.record("MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKey.init(start:expiry:delegatedUserTid:)", expected: 0) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts1.Request.GetUserDelegationKey(start: day, expiry: day))
            }
        }
    }
#endif
