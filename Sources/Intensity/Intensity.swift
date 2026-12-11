public enum Intensity {}

extension Intensity: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(mass: 1, time: -3) }
}

extension Intensity {
    public typealias Value<Scalar> = Tagged<Intensity, Scalar>
}
