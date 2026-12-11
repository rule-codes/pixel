import Pixel
import Testing

enum `Pixel Tests` {}

extension `Pixel Tests` {
    @Suite
    struct `A BGRA pixel is four premultiplied bytes` {}
}

extension `Pixel Tests`.`A BGRA pixel is four premultiplied bytes` {
    @Test func `a colour channel above alpha is no pixel, and one at or below alpha is`() {
        #expect(Pixel.BGRA(blue: 200, green: 0, red: 0, alpha: 100) == nil)
        #expect(Pixel.BGRA(blue: 0, green: 101, red: 0, alpha: 100) == nil)
        #expect(Pixel.BGRA(blue: 0, green: 0, red: 255, alpha: 254) == nil)
        #expect(Pixel.BGRA(blue: 100, green: 100, red: 100, alpha: 100) != nil)
        #expect(Pixel.BGRA(blue: 0, green: 0, red: 0, alpha: 0) != nil)
    }

    @Test func `the unchecked initializer holds the channels it is given`() throws {
        let checked = try #require(Pixel.BGRA(blue: 10, green: 20, red: 30, alpha: 40))
        let unchecked = Pixel.BGRA(unchecked: 10, green: 20, red: 30, alpha: 40)
        #expect(unchecked == checked)
        #expect(unchecked.blue == 10 && unchecked.green == 20 && unchecked.red == 30 && unchecked.alpha == 40)
    }

    @Test func `a pixel is four bytes in memory, blue, green, red, alpha, with no padding`() {
        #expect(MemoryLayout<Pixel.BGRA>.size == 4)
        #expect(MemoryLayout<Pixel.BGRA>.stride == 4)
        #expect(MemoryLayout<Pixel.BGRA>.alignment == 1)
        let pixel = Pixel.BGRA(unchecked: 1, green: 2, red: 3, alpha: 4)
        let bytes = withUnsafeBytes(of: pixel) { raw in unsafe [raw[0], raw[1], raw[2], raw[3]] }
        #expect(bytes == [1, 2, 3, 4])
    }

    @Test func `an array of pixels is their bytes back to back`() {
        let pixels = [Pixel.BGRA(unchecked: 1, green: 2, red: 3, alpha: 4), Pixel.BGRA(unchecked: 5, green: 6, red: 7, alpha: 8)]
        let bytes = pixels.withUnsafeBytes { raw in unsafe Array(raw) }
        #expect(bytes == [1, 2, 3, 4, 5, 6, 7, 8])
    }
}

extension `Pixel Tests`.`A BGRA pixel is four premultiplied bytes` {
    @Test func `an error names its reason: stride, size, a premultiplied pixel at its column and row, or overflow`() {
        let errors: [Pixel.BGRA.Error] = [
            .stride(3, needed: 4),
            .size(10, needed: 16),
            .premultiplied(x: 1, y: 2),
            .overflow,
        ]
        #expect(Set(errors).count == 4)
        #expect(Pixel.BGRA.Error.premultiplied(x: 1, y: 2) != .premultiplied(x: 2, y: 1))
        #expect(Pixel.BGRA.Error.stride(3, needed: 4) != .size(3, needed: 4))
        guard case .premultiplied(let x, let y) = errors[2] else {
            Issue.record("Expected a premultiplied error")
            return
        }
        #expect(x == 1 && y == 2)
    }
}
