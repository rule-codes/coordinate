#if Tagged
    import Coordinate
    import Testing

    enum `Coordinate Tagged Tests` {}

    extension `Coordinate Tagged Tests` {
        @Suite struct `A tagged coordinate is built from a coordinate` {
            enum Screen {}

            @Test func `The carrier initializer wraps a coordinate with named components`() {
                let value: Tagged<Screen, Coordinate<2, Int>> = Tagged(Coordinate(x: 1, y: 2))

                #expect(value.underlying.x == 1)
                #expect(value.underlying.y == 2)
            }

            @Test func `A position reads a component of a tagged coordinate`() {
                let value: Tagged<Screen, Coordinate<3, Int>> = Tagged(Coordinate(x: 1, y: 2, z: 3))
                let position: Finite.Ordinal<3> = 2

                #expect(value.underlying[position] == 3)
            }
        }
    }
#endif
