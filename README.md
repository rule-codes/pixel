# pixel

Use this package when a picture is held as eight-bit pixels in memory: a frame from a movie, a window's capture, a framework's BGRA8 buffer. `Pixel` is the family, and `Pixel.BGRA` is the one layout it holds today: blue, green, red and alpha, eight bits each, sRGB-encoded, with the colour already multiplied by alpha. A `Pixel.BGRA` is a value of four bytes and nothing else, and it converts to no other colour type here. Reading rows of bytes as a `Raster<Pixel.BGRA>` is the `Raster Pixel` target of the raster package, and the conversions to and from linear light live with the packages that own sRGB and the working pixel.

## Laws

- A `Pixel.BGRA` has eight bits a channel, sRGB-encoded and premultiplied by alpha.
- No colour channel of a `Pixel.BGRA` is above its alpha. `Pixel.BGRA(blue:green:red:alpha:)` is nil when a colour channel exceeds alpha. `Pixel.BGRA(unchecked:green:red:alpha:)` does not check: it is for channels already known to keep this law, such as those just computed from a premultiplied colour.
- Its memory layout is four `UInt8` in the order blue, green, red, alpha, with size, stride 4 and alignment 1, so an array of pixels is its bytes back to back and can be copied to and from a BGRA8 buffer whole.
- `Pixel.BGRA.Error` says why bytes could not be read as rows of pixels: `stride` for rows too close together to hold a row, `size` for a byte count that does not match the rows, `premultiplied` for a pixel whose colour exceeds its alpha, with its column and row, and `overflow` for sizes that ask for more bytes than an array can hold.
