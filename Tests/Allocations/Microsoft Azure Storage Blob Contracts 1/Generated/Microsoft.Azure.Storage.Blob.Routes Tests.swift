#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Form
    import Microsoft_Azure_Storage_Blob_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Microsoft.Azure.Storage.Blob.Joined.Fields.shape", expected: 2) { Benchmark.consume(Microsoft.Azure.Storage.Blob.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Microsoft.Azure.Storage.Blob.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(Microsoft.Azure.Storage.Blob.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Microsoft.Azure.Storage.Blob.Joined.Fields.parse(_:)", expected: 3) {
                    do { Benchmark.consume(try Microsoft.Azure.Storage.Blob.Joined<Swift.Int64>.fields.parse(&node)) } catch {}
                }
            }
            do {
                var node = Form.Node.empty
                let joined: Microsoft.Azure.Storage.Blob.Joined<Swift.Int64> = [1, 2]
                Self.record("Microsoft.Azure.Storage.Blob.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Microsoft.Azure.Storage.Blob.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
