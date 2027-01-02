package import IETF_RFC_3986

extension IETF.RFC.`3986`.URI {
    package func joining(_ path: Path) throws(Path.Error) -> Path {
        let segments = self.path.segments.filter { !$0.isEmpty }
        return segments.isEmpty ? path : try Path(segments: segments + path.segments)
    }
}
