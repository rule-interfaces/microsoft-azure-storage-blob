#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Microsoft_Azure_Storage_Blob
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MicrosoftAzureStorageBlobContracts.API.UploadPagesFromUrl.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.UploadPagesFromUrl.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.ChangeLeaseContainerBlob.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.ChangeLeaseContainerBlob.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.SubmitBatchQuery.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.SubmitBatchQuery.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.FindBlobsByTagsQuery.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.FindBlobsByTagsQuery.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.StageBlockFromUrl.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.StageBlockFromUrl.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.AbortCopyFromUrl.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.AbortCopyFromUrl.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.GetAccountInfoContainerBlob.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.GetAccountInfoContainerBlob.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.AcquireLeaseContainerBlob.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.AcquireLeaseContainerBlob.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.ReleaseLeaseContainerBlob.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.ReleaseLeaseContainerBlob.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.RenewLeaseContainerBlob.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.RenewLeaseContainerBlob.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.UploadPages.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.UploadPages.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.DeleteImmutabilityPolicy.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.DeleteImmutabilityPolicy.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.ClearPages.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.ClearPages.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.GetBlockList.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.GetBlockList.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.AppendBlockFromUrl.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.AppendBlockFromUrl.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.StageBlock.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.StageBlock.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.SetExpiry.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.SetExpiry.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.SetImmutabilityPolicy.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.SetImmutabilityPolicy.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.CopyIncremental.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.CopyIncremental.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.ChangeLeaseContainerQuery.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.ChangeLeaseContainerQuery.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.AcquireLeaseContainerQuery.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.AcquireLeaseContainerQuery.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.ReleaseLeaseContainerQuery.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.ReleaseLeaseContainerQuery.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.RenewLeaseContainerQuery.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.RenewLeaseContainerQuery.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.BreakLeaseContainerQuery.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.BreakLeaseContainerQuery.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.BreakLeaseContainerBlob.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.BreakLeaseContainerBlob.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.ListContainers.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.ListContainers.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.SetLegalHold.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.SetLegalHold.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.Resize.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.Resize.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.SetSequenceNumber.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.SetSequenceNumber.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.SetTier.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.SetTier.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.GetLayout.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.GetLayout.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.GetPageRanges.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.GetPageRanges.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.AppendBlock.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.AppendBlock.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.CommitBlockList.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.CommitBlockList.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.SetMetadataContainerBlob.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.SetMetadataContainerBlob.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.Query.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.Query.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.SetPropertiesContainer.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.SetPropertiesContainer.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.Seal.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.Seal.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.GetPageRangesDiff.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.GetPageRangesDiff.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.CreateSnapshot.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.CreateSnapshot.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.SetTags.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.SetTags.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.Undelete.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.Undelete.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.GetAccountInfoQuery.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.GetAccountInfoQuery.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.GetTags.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.GetTags.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.ListBlobsByHierarchyArrow.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.ListBlobsByHierarchyArrow.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.Rename.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.Rename.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.DeleteContainerQuery.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.DeleteContainerQuery.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.ListBlobsArrow.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.ListBlobsArrow.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.SetAccessPolicy.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.SetAccessPolicy.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.SubmitBatchContainer.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.SubmitBatchContainer.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("MicrosoftAzureStorageBlobContracts.API.FindBlobsByTagsContainer.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.FindBlobsByTagsContainer.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.ListBlobsByHierarchy.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.ListBlobsByHierarchy.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.GetAccessPolicy.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.GetAccessPolicy.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.ListBlobs.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.ListBlobs.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.GetAccountInfoContainerQuery.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.GetAccountInfoContainerQuery.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.SetMetadataContainerQuery.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.SetMetadataContainerQuery.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.Restore.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.Restore.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.CreateSession.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.CreateSession.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.Create.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.Create.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.GetPropertiesQuery.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.GetPropertiesQuery.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.SetPropertiesQuery.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.SetPropertiesQuery.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.GetStatistics.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.GetStatistics.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.GetUserDelegationKey.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.GetUserDelegationKey.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.GetPropertiesContainerQuery.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.GetPropertiesContainerQuery.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.Download.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.Download.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.CopyFromUrl.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.CopyFromUrl.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.DeleteContainerBlob.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.DeleteContainerBlob.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.GetPropertiesContainerBlob.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.GetPropertiesContainerBlob.route)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.UploadBlockBlobFromUrl.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.UploadBlockBlobFromUrl.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.CreatePageBlob.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.CreatePageBlob.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.StartCopyFromUrl.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.StartCopyFromUrl.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.CreateAppendBlob.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.CreateAppendBlob.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.UploadBlockBlob.route", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.UploadBlockBlob.route) }
            Self.record("MicrosoftAzureStorageBlobContracts.API.ListBlobsByHierarchyArrow.reply", expected: 1) {
                Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.ListBlobsByHierarchyArrow.reply)
            }
            Self.record("MicrosoftAzureStorageBlobContracts.API.ListBlobsArrow.reply", expected: 1) { Benchmark.consume(MicrosoftAzureStorageBlobContracts.API.ListBlobsArrow.reply) }
        }
    }
#endif
