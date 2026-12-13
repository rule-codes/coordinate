import Vector

extension Coordinate where N == 2 {
    public init(x: Scalar, y: Scalar) {
        self.init(components: Vector(x: x, y: y))
    }

    public var x: Scalar { components.x }

    public var y: Scalar { components.y }
}
