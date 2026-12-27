import Coordinate
import Testing

enum `Coordinate Tests` {}

extension `Coordinate Tests` {
    @Suite struct `Coordinates preserve dimension and scalar representation` {
        private func dimension<let N: Int>(_ type: Vector<N, Int>.Type) {
            let value = Coordinate(components: Vector<N, Int>(InlineArray { $0 }))
            for (i, position) in Finite.Ordinal<N>.allCases.enumerated() { #expect(value[position] == i) }
            #expect(Set([value, value]).count == 1)
        }
        @Test func `Coordinates preserve components in one two three and eight dimensions`() {
            dimension(Vector<1, Int>.self)
            dimension(Vector<2, Int>.self)
            dimension(Vector<3, Int>.self)
            dimension(Vector<8, Int>.self)
        }
    }
}

@Test
func `a system converts between points and coordinates`() {
    let origin = 10
    let system = Coordinate<1, Int>.System<Int, Never>(
        coordinates: { Coordinate(x: $0 - origin) },
        point: { $0.x + origin }
    )
    #expect(system.coordinates(of: 13) == Coordinate(x: 3))
    #expect(system.point(at: Coordinate(x: -4)) == 6)
}

@Test
func `a one dimensional coordinate orders and reads as its raw value`() {
    let low = Coordinate<1, Int>(rawValue: 2)
    let high = Coordinate<1, Int>(rawValue: 5)
    #expect(low.rawValue == 2)
    #expect(low < high)
    #expect(!(high < low))
}
