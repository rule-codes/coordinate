#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coordinate
    import Ordinal
    import Testing
    import Vector

    extension Allocations {
        // WHY: set once and never mutated; the optimizer cannot fold the counted call.
        nonisolated(unsafe) static let scalar: Swift.Int = 1
        // WHY: set once and never mutated; the optimizer cannot fold the counted call.
        nonisolated(unsafe) static let position: Ordinal = 1
        // WHY: set once and never mutated; the optimizer cannot fold the counted call.
        nonisolated(unsafe) static let pair = Coordinate<2, Swift.Int>(x: 1, y: 2)
        // WHY: set once and never mutated; the optimizer cannot fold the counted call.
        nonisolated(unsafe) static let vector = Vector<2, Swift.Int>(x: 1, y: 2)
        // WHY: set once and never mutated; the optimizer cannot fold the counted call.
        nonisolated(unsafe) static let system = Coordinate<2, Swift.Int>.System<Vector<2, Swift.Int>, Swift.Never>(
            coordinates: { Coordinate(components: $0) },
            point: { $0.components }
        )

        @Test
        func `Coordinate.init(components:) by hand`() {
            Self.record("Coordinate.init(components:)", expected: 0) {
                Benchmark.consume(Coordinate<2, Swift.Int>(components: Self.vector))
            }
        }

        @Test
        func `Coordinate.init(_:) by hand`() {
            Self.record("Coordinate.init(_:)", expected: 0) {
                Benchmark.consume(Coordinate<2, Swift.Int>([Self.scalar, Self.scalar]))
            }
        }

        @Test
        func `Coordinate.init(repeating:) by hand`() {
            Self.record("Coordinate.init(repeating:)", expected: 0) {
                Benchmark.consume(Coordinate<2, Swift.Int>(repeating: Self.scalar))
            }
        }

        @Test
        func `Coordinate.subscript(_:) by hand`() {
            Self.record("Coordinate.subscript(_:)", expected: 0) {
                Benchmark.consume(Self.pair[Self.position])
            }
        }

        @Test
        func `Coordinate.System.init(coordinates:point:) by hand`() {
            Self.record("Coordinate.System.init(coordinates:point:)", expected: 0) {
                Benchmark.consume(
                    Coordinate<2, Swift.Int>.System<Vector<2, Swift.Int>, Swift.Never>(
                        coordinates: { Coordinate(components: $0) },
                        point: { $0.components }
                    )
                )
            }
        }

        @Test
        func `Coordinate.System.coordinates(of:) by hand`() {
            Self.record("Coordinate.System.coordinates(of:)", expected: 0) {
                Benchmark.consume(Self.system.coordinates(of: Self.vector))
            }
        }

        @Test
        func `Coordinate.System.point(at:) by hand`() {
            Self.record("Coordinate.System.point(at:)", expected: 0) {
                Benchmark.consume(Self.system.point(at: Self.pair))
            }
        }
    }
#endif
