#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Intensity
    import Testing

    extension Allocations {
        @Test
        func `Intensity times an area`() {
            let intensity = Intensity.amount(3.0)
            let area = Space::Space.Area<Space.Physical>.amount(2.0)
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) { Benchmark.consume(intensity * area) }
        }

        @Test
        func `Power over an area`() {
            let power = Power.watts(6.0)
            let area = Space::Space.Area<Space.Physical>.amount(2.0)
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) { Benchmark.consume(power / area) }
        }
    }
#endif
