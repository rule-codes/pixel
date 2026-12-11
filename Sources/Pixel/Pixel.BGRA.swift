extension Pixel {
    public struct BGRA: Hashable, Sendable {
        public let blue: UInt8
        public let green: UInt8
        public let red: UInt8
        public let alpha: UInt8

        public init?(blue: UInt8, green: UInt8, red: UInt8, alpha: UInt8) {
            guard blue <= alpha, green <= alpha, red <= alpha else { return nil }
            self.init(unchecked: blue, green: green, red: red, alpha: alpha)
        }

        public init(unchecked blue: UInt8, green: UInt8, red: UInt8, alpha: UInt8) {
            self.blue = blue
            self.green = green
            self.red = red
            self.alpha = alpha
        }
    }
}
