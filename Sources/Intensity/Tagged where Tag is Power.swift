public import Quantity

extension Tagged::Tagged where Tag == Power, Underlying: FloatingPoint {
    @inlinable
    public static func / (lhs: Self, rhs: Space::Space.Area<Space.Physical>.Value<Underlying>) -> Intensity.Value<Underlying> {
        Intensity.amount(lhs.underlying / rhs.underlying)
    }
}
