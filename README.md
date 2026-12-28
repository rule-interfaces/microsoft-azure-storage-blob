# microsoft-azure-storage-blob

An unofficial interface for the Microsoft API. Not affiliated with or endorsed by Microsoft.

Azure Blob Storage's API as a typed interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/microsoft-azure-storage-blob", branch: "main")`
- `.product(name: "Microsoft Azure Storage Blob", package: "microsoft-azure-storage-blob")`
- `.product(name: "Microsoft Azure Storage Blob HTTP Client", package: "microsoft-azure-storage-blob")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Microsoft Azure Storage Blob Test Support", package: "microsoft-azure-storage-blob")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

Module `XML` here has the same name as the one of apple/swift-mmio, and no alias is known to build both into one app.

## Products

- `Microsoft Azure Storage Blob` (library)
- `Microsoft Azure Storage Blob HTTP Client` (library)
- `Microsoft Azure Storage Blob Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `MicrosoftAzureStorageBlobContracts.API`

- `uploadPagesFromUrl(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=page`
- `changeLease(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=lease`
- `submitBatch(_:_:_:)`: `POST /?comp=batch`
- `findBlobsByTags(_:_:)`: `GET /?comp=blobs`
- `stageBlockFromUrl(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=block`
- `abortCopyFromUrl(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=copy`
- `getAccountInfo(container:blob:_:_:)`: `GET /{container}/{blob}?restype=account&comp=properties`
- `acquireLease(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=lease`
- `releaseLease(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=lease`
- `renewLease(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=lease`
- `uploadPages(container:blob:_:_:_:)`: `PUT /{container}/{blob}?comp=page`
- `deleteImmutabilityPolicy(container:blob:_:_:)`: `DELETE /{container}/{blob}?comp=immutabilityPolicies`
- `clearPages(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=page`
- `getBlockList(container:blob:_:_:)`: `GET /{container}/{blob}?comp=blocklist`
- `appendBlockFromUrl(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=appendblock`
- `stageBlock(container:blob:_:_:_:)`: `PUT /{container}/{blob}?comp=block`
- `setExpiry(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=expiry`
- `setImmutabilityPolicy(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=immutabilityPolicies`
- `copyIncremental(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=incrementalcopy`
- `changeLease(container:_:_:)`: `PUT /{container}?comp=lease&restype=container`
- `acquireLease(container:_:_:)`: `PUT /{container}?comp=lease&restype=container`
- `releaseLease(container:_:_:)`: `PUT /{container}?comp=lease&restype=container`
- `renewLease(container:_:_:)`: `PUT /{container}?comp=lease&restype=container`
- `breakLease(container:_:_:)`: `PUT /{container}?comp=lease&restype=container`
- `breakLease(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=lease`
- `listContainers(_:_:)`: `GET /?comp=list`
- `setLegalHold(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=legalhold`
- `resize(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=properties`
- `setSequenceNumber(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=properties`
- `setTier(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=tier`
- `getLayout(container:blob:_:_:)`: `GET /{container}/{blob}?comp=layout`
- `getPageRanges(container:blob:_:_:)`: `GET /{container}/{blob}?comp=pagelist`
- `appendBlock(container:blob:_:_:_:)`: `PUT /{container}/{blob}?comp=appendblock`
- `commitBlockList(container:blob:_:_:_:)`: `PUT /{container}/{blob}?comp=blocklist`
- `setMetadata(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=metadata`
- `query(container:blob:_:_:_:)`: `POST /{container}/{blob}?comp=query`
- `setProperties(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=properties`
- `seal(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=seal`
- `getPageRangesDiff(container:blob:_:_:)`: `GET /{container}/{blob}?comp=pagelist`
- `createSnapshot(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=snapshot`
- `setTags(container:blob:_:_:_:)`: `PUT /{container}/{blob}?comp=tags`
- `undelete(container:blob:_:_:)`: `PUT /{container}/{blob}?comp=undelete`
- `getAccountInfo(_:_:)`: `GET /?restype=account&comp=properties`
- `getTags(container:blob:_:_:)`: `GET /{container}/{blob}?comp=tags`
- `listBlobsByHierarchyArrow(container:_:_:)`: `GET /{container}?restype=container&comp=list`
- `rename(container:_:_:)`: `PUT /{container}?restype=container&comp=rename`
- `delete(container:_:_:)`: `DELETE /{container}?restype=container`
- `listBlobsArrow(container:_:_:)`: `GET /{container}?restype=container&comp=list`
- `setAccessPolicy(container:_:_:_:)`: `PUT /{container}?restype=container&comp=acl`
- `submitBatch(container:_:_:_:)`: `POST /{container}?restype=container&comp=batch`
- `findBlobsByTags(container:_:_:)`: `GET /{container}?restype=container&comp=blobs`
- `listBlobsByHierarchy(container:_:_:)`: `GET /{container}?restype=container&comp=list`
- `getAccessPolicy(container:_:_:)`: `GET /{container}?restype=container&comp=acl`
- `listBlobs(container:_:_:)`: `GET /{container}?restype=container&comp=list`
- `getAccountInfo(container:_:_:)`: `GET /{container}?restype=account&comp=properties`
- `setMetadata(container:_:_:)`: `PUT /{container}?restype=container&comp=metadata`
- `restore(container:_:_:)`: `PUT /{container}?restype=container&comp=undelete`
- `createSession(container:_:_:_:)`: `POST /{container}?restype=container&comp=session`
- `create(container:_:_:)`: `PUT /{container}?restype=container`
- `getProperties(_:_:)`: `GET /?restype=service&comp=properties`
- `setProperties(_:_:_:)`: `PUT /?restype=service&comp=properties`
- `getStatistics(_:_:)`: `GET /?restype=service&comp=stats`
- `getUserDelegationKey(_:_:_:)`: `POST /?restype=service&comp=userdelegationkey`
- `getProperties(container:_:_:)`: `GET /{container}?restype=container`
- `download(container:blob:_:_:)`: `GET /{container}/{blob}`
- `copyFromUrl(container:blob:_:_:)`: `PUT /{container}/{blob}`
- `delete(container:blob:_:_:)`: `DELETE /{container}/{blob}`
- `getProperties(container:blob:_:_:)`: `HEAD /{container}/{blob}`
- `uploadBlockBlobFromUrl(container:blob:_:_:)`: `PUT /{container}/{blob}`
- `createPageBlob(container:blob:_:_:)`: `PUT /{container}/{blob}`
- `startCopyFromUrl(container:blob:_:_:)`: `PUT /{container}/{blob}`
- `createAppendBlob(container:blob:_:_:)`: `PUT /{container}/{blob}`
- `uploadBlockBlob(container:blob:_:_:_:)`: `PUT /{container}/{blob}`

## Laws

- `Microsoft.Azure.Storage.Blob.API.Laws.reads(_:)`

## Left out

- Shared access signatures: neither making one nor sending one in place of a key or a token.
- The parts of a batch: `submitBatch` takes and gives the bytes of the multipart body, with the media type that names its boundary.
- What stands in Apache Arrow (`listBlobsArrow`, `listBlobsByHierarchyArrow`) and the Avro reply of `query` are given as bytes. Where the service answers a request for Arrow with XML, the call throws `unreadable`.
- The order between `committed`, `uncommitted` and `latest` in `commitBlockList`: the blocks of each stand together, in that order. A list of `latest` alone keeps its order.
- Dates in headers and listings are the text the service sends, such as `Fri, 17 Nov 2017 05:16:48 GMT`.
- What the description leaves out: Azure Data Lake Storage's own operations on directories and files, and retries to a secondary region.
- The address of the account is yours to give: `endpoint`, such as `https://<account>.blob.core.windows.net`.

## Notice

The description in `Tests/Fixtures` is Microsoft's and keeps its own licence (MIT, `Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add. The package speaks version 2026-12-06 of the service. It is independent of Microsoft.
