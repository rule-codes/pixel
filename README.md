# pixel

Use this package when a picture is held as eight-bit pixels in memory: a frame from a movie, a window's capture, a framework's BGRA8 buffer. `Pixel` is the family; `Pixel.BGRA` is the one layout it holds today, blue, green, red and alpha, eight bits each, sRGB-encoded, the colour already multiplied by alpha. A `Pixel.BGRA` is a value of four bytes and nothing else: it converts to no other colour type here. Reading rows of bytes as a `Raster<Pixel.BGRA>` is the `Raster Pixel` target of swift-raster, and the conversions to and from linear light live with the packages that own sRGB and the working pixel.

`Pixel.BGRA(blue:green:red:alpha:)` is nil when a colour channel exceeds alpha. `Pixel.BGRA(unchecked:green:red:alpha:)` is for channels already known to hold that law, such as those just computed from a premultiplied colour; it does not check them.

`Pixel.BGRA.Error` is why bytes could not be read as rows of pixels: a stride too short for a row, a byte count that does not match the rows, a pixel whose colour exceeds its alpha (with its column and row), or sizes that cannot be counted.

## Laws

- A `Pixel.BGRA` has eight bits a channel, sRGB-encoded and premultiplied by alpha.
- No colour channel of a `Pixel.BGRA` is above its alpha. The failable initializer refuses such channels; the unchecked one trusts its caller.
- Its memory layout is four `UInt8` in the order blue, green, red, alpha, with size, stride 4 and alignment 1, so an array of pixels is its bytes back to back and can be copied to and from a BGRA8 buffer whole.
