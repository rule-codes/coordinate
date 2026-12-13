import Vector

extension Coordinate where N == 1 {
    public init(x: Scalar) {
        self.init(components: Vector(x: x))
    }

    public var x: Scalar { components.x }
}
