#if Tagged
    public import Tagged

    extension Tagged where Tag: ~Copyable & ~Escapable {
        @available(*, deprecated, message: "rewrite: Tagged.init(Coordinate(x: $0))")
        public init<Scalar>(x: Scalar)
        where Underlying == Coordinate<1, Scalar> {
            self.init(Coordinate(x: x))
        }

        @available(*, deprecated, message: "rewrite: Tagged.init(Coordinate(x: $0, y: $1))")
        public init<Scalar>(x: Scalar, y: Scalar)
        where Underlying == Coordinate<2, Scalar> {
            self.init(Coordinate(x: x, y: y))
        }

        @available(*, deprecated, message: "rewrite: Tagged.init(Coordinate(x: $0, y: $1, z: $2))")
        public init<Scalar>(x: Scalar, y: Scalar, z: Scalar)
        where Underlying == Coordinate<3, Scalar> {
            self.init(Coordinate(x: x, y: y, z: z))
        }
    }
#endif
