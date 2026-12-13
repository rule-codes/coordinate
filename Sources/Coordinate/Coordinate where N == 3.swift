import Vector

extension Coordinate where N == 3 {
    public init(x: Scalar, y: Scalar, z: Scalar) {
        self.init(components: Vector(x: x, y: y, z: z))
    }

    public var x: Scalar { components.x }

    public var y: Scalar { components.y }

    public var z: Scalar { components.z }
}
