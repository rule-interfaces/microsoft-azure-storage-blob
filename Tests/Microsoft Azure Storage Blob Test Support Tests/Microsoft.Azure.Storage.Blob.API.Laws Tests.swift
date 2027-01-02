import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Microsoft_Azure_Storage_Blob
import Microsoft_Azure_Storage_Blob_Test_Support
import Testing

@Suite struct `Microsoft.Azure.Storage.Blob.API.Laws Tests` {}

extension `Microsoft.Azure.Storage.Blob.API.Laws Tests` {
    static let source = "https://other.blob.core.windows.net/box/a"

    static let body: [Byte] = [Byte](utf8: "12")

    static let shared: [(name: String, call: Microsoft.Azure.Storage.Blob.API.Call)] = [
        ("startCopyFromUrl", .startCopyFromUrl(container: "box", blob: "a/b c", .init(), .init(copySource: source))),
        ("copyFromUrl", .copyFromUrl(container: "box", blob: "a/b c", .init(), .init(copySource: source))),
        ("uploadBlockBlob", .uploadBlockBlob(container: "box", blob: "a/b c", .init(), .init(), body)),
        ("uploadBlockBlobFromUrl", .uploadBlockBlobFromUrl(container: "box", blob: "a/b c", .init(), .init(copySource: source))),
        ("createAppendBlob", .createAppendBlob(container: "box", blob: "a/b c", .init(), .init(metadata: ["a": "b"]))),
        ("createPageBlob", .createPageBlob(container: "box", blob: "a/b c", .init(), .init(blobContentLength: 512))),
        ("appendBlock", .appendBlock(container: "box", blob: "a", .init(), .init(), body)),
        ("appendBlockFromUrl", .appendBlockFromUrl(container: "box", blob: "a", .init(), .init(copySource: source))),
        ("stageBlock", .stageBlock(container: "box", blob: "a", .init(blockId: .init(bytes: body)), .init(), body)),
        ("stageBlockFromUrl", .stageBlockFromUrl(container: "box", blob: "a", .init(blockId: .init(bytes: body)), .init(copySource: source))),
        ("uploadPages", .uploadPages(container: "box", blob: "a", .init(), .init(range: "bytes=0-511"), body)),
        ("uploadPagesFromUrl", .uploadPagesFromUrl(container: "box", blob: "a", .init(), .init(copySource: source, sourceRange: "bytes=0-511", range: "bytes=0-511"))),
        ("clearPages", .clearPages(container: "box", blob: "a", .init(), .init(range: "bytes=0-511"))),
        ("setProperties", .setPropertiesContainer(container: "box", blob: "a", .init(), .init(blobContentType: "text/plain"))),
        ("resize", .resize(container: "box", blob: "a", .init(), .init(blobContentLength: 512))),
        ("setSequenceNumber", .setSequenceNumber(container: "box", blob: "a", .init(), .init(sequenceNumberAction: .increment))),
        ("acquireLease", .acquireLeaseContainerBlob(container: "box", blob: "a", .init(), .init(leaseDuration: 15))),
        ("breakLease", .breakLeaseContainerBlob(container: "box", blob: "a", .init(), .init())),
        ("a container's renewLease", .renewLeaseContainerQuery(container: "box", .init(), .init(leaseId: "1"))),
        ("listBlobs", .listBlobs(container: "box", .init(include: [.metadata]), .init())),
        ("listBlobsByHierarchy", .listBlobsByHierarchy(container: "box", .init(delimiter: "/"), .init())),
        ("listBlobsArrow", .listBlobsArrow(container: "box", .init(), .init())),
        ("listBlobsByHierarchyArrow", .listBlobsByHierarchyArrow(container: "box", .init(delimiter: "/"), .init())),
        ("download", .download(container: "box", blob: "a/b c", .init(), .init(range: "bytes=0-9"))),
        ("a container's getProperties", .getPropertiesContainerQuery(container: "box", .init(), .init())),
        ("a blob's getProperties", .getPropertiesContainerBlob(container: "box", blob: "a", .init(), .init())),
        ("the service's getProperties", .getPropertiesQuery(.init(), .init())),
    ]

    static var names: [String] { shared.map { $0.name } }

    @Test(arguments: `Microsoft.Azure.Storage.Blob.API.Laws Tests`.names)
    func `a call is read back as itself from what it sends, also where others share its address`(name: String) throws {
        let call = try #require(Self.shared.first { $0.name == name }?.call)
        #expect(try Microsoft.Azure.Storage.Blob.API.Laws.reads(call))
    }

    @Test
    func `a list of blocks is sent as Microsoft's XML, in its own order`() throws {
        let call = Microsoft.Azure.Storage.Blob.API.Call.commitBlockList(
            container: "box",
            blob: "a",
            .init(),
            .init(),
            [.latest(.init(bytes: [Byte(1)])), .committed(.init(bytes: [Byte(2)])), .uncommitted(.init(bytes: [Byte(3)])), .latest(.init(bytes: [Byte(4)]))]
        )
        let request = try Microsoft.Azure.Storage.Blob.API.router.request(for: call)
        let body = String(decoding: request.content ?? [], as: UTF8.self)
        #expect(body.hasSuffix("<BlockList><Latest>AQ==</Latest><Committed>Ag==</Committed><Uncommitted>Aw==</Uncommitted><Latest>BA==</Latest></BlockList>"))
        #expect(try Microsoft.Azure.Storage.Blob.API.Laws.reads(call))
    }

    @Test
    func `a batch is sent in the media type that names its boundary`() throws {
        let call = Microsoft.Azure.Storage.Blob.API.Call.submitBatchQuery(
            .init(),
            .init(),
            .init(Self.body, as: try HTTP.MediaType("multipart/mixed; boundary=batch_1"))
        )
        let request = try Microsoft.Azure.Storage.Blob.API.router.request(for: call)
        #expect(request.target.reference == "/?comp=batch")
        #expect(request.headers[.contentType].first?.text == "multipart/mixed; boundary=batch_1")
        #expect(try Microsoft.Azure.Storage.Blob.API.Laws.reads(call))
    }
}
