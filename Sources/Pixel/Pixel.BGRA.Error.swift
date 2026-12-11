public import Cardinal
public import Ordinal

extension Pixel.BGRA {
    public enum Error: Swift.Error, Hashable, Sendable {
        case stride(Cardinal, needed: Cardinal)
        case size(Cardinal, needed: Cardinal)
        case premultiplied(x: Ordinal, y: Ordinal)
        case overflow
    }
}
