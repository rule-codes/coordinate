public import Finite
public import Vector

public struct Coordinate<let N: Int, Scalar> {
    public let components: Vector<N, Scalar>

    public init(components: Vector<N, Scalar>) { self.components = components }
}

extension Coordinate: Equatable where Scalar: Equatable {}
extension Coordinate: Hashable where Scalar: Hashable {}
extension Coordinate: Sendable where Scalar: Sendable {}

extension Coordinate where N == 1 {
    public init(rawValue: Scalar) { self.init(components: Vector(repeating: rawValue)) }
    public var rawValue: Scalar { self[0] }
}

extension Coordinate: Comparable where N == 1, Scalar: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool { lhs[0] < rhs[0] }
}

extension Coordinate {
    @inlinable
    public subscript(position: Finite.Ordinal<N>) -> Scalar { components[position] }
}

extension Coordinate {

    public init(_ components: consuming InlineArray<N, Scalar>) {
        self.init(components: Vector(components))
    }

    public init(repeating value: Scalar) {
        self.init(components: Vector(repeating: value))
    }
}
