# Notice

`openapi.json` in this folder is Microsoft's description of the Azure Blob Storage service, version 2026-12-06, copied
unchanged from https://github.com/Azure/azure-rest-api-specs, file
`specification/storage/data-plane/BlobStorage/stable/2026-12-06/generated_blob.json`, at commit
`699b1cecd72ba8c3fb61586603b1225b0abfcb20`. It was copied on 28 December 2026. It is licensed under the MIT Licence, the
text of which is in `LICENSE`, unchanged from that commit.

Version 2027-03-07 stands beside it with the same operations. On 28 December 2026 only beta releases of Microsoft's
libraries sent it, while Microsoft had said on 6 October 2026 that 2026-12-06 is in use on all of its storage
(https://github.com/Azure/azure-sdk-for-go/issues/27543).

The file was not changed by us. What we read differently is in `profile.json`:

- `paths`: the description leaves out the container and the blob, which it takes to be part of the server's address. Each
  operation stands at its own, `/{container}` or `/{container}/{blob}`, as in `blob.json` beside the description.
- Two operations that Microsoft's TypeSpec source has are missing from the description, because the address its generator
  gave them was taken: creating a page blob, and the account's information asked of a container. They are added under
  `corrections`. Creating a page blob is stated as creating an append blob is, with the size, the sequence number and the
  tier that `blob.json` gives it.
- `parameters` and `headers`: `x-ms-meta` and `x-ms-or` are families of headers (`x-ms-meta-*`), as `blob.json` says and
  as metadata is sent. `Content-Length` of a request is left to the client that sends it, and `x-ms-version` is set by
  the package.
- A blob in a listing need not state `Deleted` or `Snapshot`: Microsoft's own example of the reply has neither
  (https://github.com/MicrosoftDocs/azure-docs, `articles/storage/common/storage-rest-api-auth.md`).
- A batch is bytes with the media type that names its boundary, in the request and in the reply. The description states
  a form for the one and a string for the other.
- Encryption keys, the authorization of a copy's source, a user delegation key and a session's credentials are marked as
  sensitive, so that no printed value shows them.
