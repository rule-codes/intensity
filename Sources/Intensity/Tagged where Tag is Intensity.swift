public import Quantity

extension Tagged::Tagged where Tag == Intensity, Underlying: Numeric {
    @inlinable
    public static func * (lhs: Self, rhs: Space::Space.Area<Space.Physical>.Value<Underlying>) -> Power.Value<Underlying> {
        Power.watts(lhs.underlying * rhs.underlying)
    }
}
