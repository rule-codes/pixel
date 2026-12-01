extension Pixel {
    /// One pixel of eight bits a channel: blue, green, red and alpha, in that order in memory, sRGB-encoded, the
    /// colour already multiplied by alpha, so no colour channel exceeds alpha.
    public struct BGRA: Hashable, Sendable {
        public let blue: UInt8
        public let green: UInt8
        public let red: UInt8
        public let alpha: UInt8

        /// Nil when a colour channel exceeds the alpha, which a premultiplied pixel never does.
        public init?(blue: UInt8, green: UInt8, red: UInt8, alpha: UInt8) {
            guard blue <= alpha, green <= alpha, red <= alpha else { return nil }
            self.init(unchecked: blue, green: green, red: red, alpha: alpha)
        }

        /// A pixel of channels the caller knows hold the law: no colour channel above alpha.
        public init(unchecked blue: UInt8, green: UInt8, red: UInt8, alpha: UInt8) {
            self.blue = blue
            self.green = green
            self.red = red
            self.alpha = alpha
        }
    }
}
