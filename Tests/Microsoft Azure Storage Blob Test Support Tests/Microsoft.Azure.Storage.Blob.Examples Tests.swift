import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Microsoft_Azure_Storage_Blob
import Microsoft_Azure_Storage_Blob_Types
import Testing
import XML

@Suite struct `Microsoft.Azure.Storage.Blob.Examples Tests` {}

extension `Microsoft.Azure.Storage.Blob.Examples Tests` {
    static func expectRoundTrip<Value: XML.Coded & Equatable>(_ value: Value, as root: XML.Tag) throws {
        #expect(try Value.markup.read(try Value.markup.element(value, as: root)) == value)
    }

    static func read<Value: XML.Coded>(_ type: Value.Type, _ text: String) throws -> Value {
        try Value.markup.read(try XML.parse(text).root)
    }

    @Test
    func `the containers of Microsoft's article are read and written`() throws {
        let list = try Self.read(
            Microsoft.Azure.Storage.Blob.ListContainersResponse.self,
            """
            <?xml version="1.0" encoding="utf-8"?>
            <EnumerationResults
              ServiceEndpoint="http://contosorest.blob.core.windows.net/">
              <Containers>
                <Container>
                  <Name>container-1</Name>
                  <Properties>
                    <Last-Modified>Thu, 16 Mar 2017 22:39:48 GMT</Last-Modified>
                    <Etag>"0x8D46CBD5A7C301D"</Etag>
                    <LeaseStatus>unlocked</LeaseStatus>
                    <LeaseState>available</LeaseState>
                  </Properties>
                </Container>
                <Container>
                  <Name>container-2</Name>
                  <Properties>
                    <Last-Modified>Thu, 16 Mar 2017 22:40:50 GMT</Last-Modified>
                    <Etag>"0x8D46CBD7F49E9BD"</Etag>
                    <LeaseStatus>unlocked</LeaseStatus>
                    <LeaseState>available</LeaseState>
                  </Properties>
                </Container>
                <Container>
                  <Name>container-3</Name>
                  <Properties>
                    <Last-Modified>Thu, 16 Mar 2017 22:41:10 GMT</Last-Modified>
                    <Etag>"0x8D46CBD8B243D68"</Etag>
                    <LeaseStatus>unlocked</LeaseStatus>
                    <LeaseState>available</LeaseState>
                  </Properties>
                </Container>
                <Container>
                  <Name>container-4</Name>
                  <Properties>
                    <Last-Modified>Thu, 16 Mar 2017 22:41:25 GMT</Last-Modified>
                    <Etag>"0x8D46CBD93FED46F"</Etag>
                    <LeaseStatus>unlocked</LeaseStatus>
                    <LeaseState>available</LeaseState>
                    </Properties>
                  </Container>
                  <Container>
                    <Name>container-5</Name>
                    <Properties>
                      <Last-Modified>Thu, 16 Mar 2017 22:41:39 GMT</Last-Modified>
                      <Etag>"0x8D46CBD9C762815"</Etag>
                      <LeaseStatus>unlocked</LeaseStatus>
                      <LeaseState>available</LeaseState>
                    </Properties>
                  </Container>
              </Containers>
              <NextMarker />
            </EnumerationResults>
            """
        )
        #expect(list.containers.map(\.name) == ["container-1", "container-2", "container-3", "container-4", "container-5"])
        #expect(list.containers.first?.properties.etag == "\"0x8D46CBD5A7C301D\"")
        #expect(list.containers.first?.properties.leaseState == .available)
        #expect(try list.containers.first?.properties.lastModified.value == IETF.RFC.`9110`.Date("Thu Mar 16 22:39:48 2017"))
        try Self.expectRoundTrip(list, as: "EnumerationResults")
    }

    @Test
    func `the blobs of Microsoft's article, which state neither Deleted nor Snapshot, are read and written`() throws {
        let list = try Self.read(
            Microsoft.Azure.Storage.Blob.ListBlobsResponse.self,
            """
            <?xml version="1.0" encoding="utf-8"?>
            <EnumerationResults
                ServiceEndpoint="http://contosorest.blob.core.windows.net/" ContainerName="container-1">
                <Blobs>
                    <Blob>
                        <Name>DogInCatTree.png</Name>
                        <Properties><Last-Modified>Fri, 17 Nov 2017 01:41:14 GMT</Last-Modified>
                        <Etag>0x8D52D5C4A4C96B0</Etag>
                        <Content-Length>419416</Content-Length>
                        <Content-Type>image/png</Content-Type>
                        <Content-Encoding />
                        <Content-Language />
                        <Content-MD5 />
                        <Cache-Control />
                        <Content-Disposition />
                        <BlobType>BlockBlob</BlobType>
                        <LeaseStatus>unlocked</LeaseStatus>
                        <LeaseState>available</LeaseState>
                        <ServerEncrypted>true</ServerEncrypted>
                        </Properties>
                    </Blob>
                    <Blob>
                        <Name>GuyEyeingOreos.png</Name>
                        <Properties>
                            <Last-Modified>Fri, 17 Nov 2017 01:41:14 GMT</Last-Modified>
                            <Etag>0x8D52D5C4A25A6F6</Etag>
                            <Content-Length>167464</Content-Length>
                            <Content-Type>image/png</Content-Type>
                            <Content-Encoding />
                            <Content-Language />
                            <Content-MD5 />
                            <Cache-Control />
                            <Content-Disposition />
                            <BlobType>BlockBlob</BlobType>
                            <LeaseStatus>unlocked</LeaseStatus>
                            <LeaseState>available</LeaseState>
                            <ServerEncrypted>true</ServerEncrypted>
                        </Properties>
                        </Blob>
                    </Blobs>
                <NextMarker />
            </EnumerationResults>
            """
        )
        #expect(list.containerName == "container-1")
        #expect(list.blobs.map(\.name.content) == ["DogInCatTree.png", "GuyEyeingOreos.png"])
        #expect(list.blobs.first?.properties.contentLength == 419_416)
        #expect(list.blobs.first?.properties.blobType == .blockBlob)
        #expect(list.blobs.first?.deleted == nil)
        #expect(list.nextMarker?.isEmpty == true)
        try Self.expectRoundTrip(list, as: "EnumerationResults")
    }

    @Test
    func `a blob keeps its metadata by name, its tags, and a name that is encoded`() throws {
        let item = try Self.read(
            Microsoft.Azure.Storage.Blob.BlobItem.self,
            """
            <Blob><Name Encoded="true">a%EF%BF%BE</Name><Properties><Last-Modified>x</Last-Modified><Etag>y</Etag></Properties>
            <Metadata Encrypted="k"><maker>coen</maker><year>2026</year></Metadata>
            <Tags><TagSet><Tag><Key>a</Key><Value>b</Value></Tag></TagSet></Tags><OrMetadata><or-1_2>complete</or-1_2></OrMetadata></Blob>
            """
        )
        #expect(item.name == .init(encoded: true, content: "a%EF%BF%BE"))
        #expect(item.metadata == .init(encrypted: "k", additional: ["maker": "coen", "year": "2026"]))
        #expect(item.tags?.tagSet == [.init(key: "a", value: "b")])
        #expect(item.orMetadata == ["or-1_2": "complete"])
        try Self.expectRoundTrip(item, as: "Blob")
    }

    @Test
    func `a hierarchy without blobs and an access policy without identifiers are read as empty`() throws {
        let tree = try Self.read(
            Microsoft.Azure.Storage.Blob.ListBlobsHierarchicalResponse.self,
            """
            <EnumerationResults ServiceEndpoint="a" ContainerName="b"><Delimiter>/</Delimiter><Blobs><BlobPrefix><Name>c/</Name></BlobPrefix></Blobs></EnumerationResults>
            """
        )
        #expect(tree.blobs.blob.isEmpty)
        #expect(tree.blobs.blobPrefix?.map(\.name.content) == ["c/"])
        #expect(try Self.read(Microsoft.Azure.Storage.Blob.SignedIdentifiers.self, "<SignedIdentifiers />").signedIdentifier.isEmpty)
    }

    @Test
    func `a session's credentials and a customer's encryption key are never shown`() {
        let credentials = Microsoft.Azure.Storage.Blob.SessionCredentials(sessionToken: "hush-1", sessionKey: "hush-2")
        let headers = Microsoft.Azure.Storage.Blob.API.Request.DownloadHeaders(encryptionKey: "hush-3")
        var shown = "\(credentials)\(headers)"
        dump(credentials, to: &shown)
        dump(headers, to: &shown)
        #expect(!shown.contains("hush"))
    }

    @Test
    func `a refusal in XML gives Microsoft's code and message, also one the description does not name`() throws {
        let text = "\u{FEFF}<?xml version=\"1.0\" encoding=\"utf-8\"?><Error><Code>ContainerNotFound</Code><Message>No such container.</Message></Error>"
        var response = HTTP.Router.Response(status: .notFound, content: [Byte](utf8: text))
        let failure = try Microsoft.Azure.Storage.Blob.Failure.Refusal().parse(&response)
        #expect(failure == .refused(.notFound, error: .init(code: .containerNotFound, message: "No such container.")))

        var written = HTTP.Router.Response(status: .ok)
        try Microsoft.Azure.Storage.Blob.Failure.Refusal().serialize(failure, into: &written)
        #expect(try Microsoft.Azure.Storage.Blob.Failure.Refusal().parse(&written) == failure)
    }
}
