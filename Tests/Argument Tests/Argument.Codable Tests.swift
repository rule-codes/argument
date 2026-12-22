import Testing

@testable import Argument

@Suite
struct `Argument.Codable Tests` {

    @Test
    func `Int parses valid decimal`() {
        #expect(Int(argument: "42") == 42)
        #expect(Int(argument: "-7") == -7)
        #expect(Int(argument: "0") == 0)
    }

    @Test
    func `Int returns nil for invalid`() {
        #expect(Int(argument: "not-num") == nil)
        #expect(Int(argument: "") == nil)
    }

    @Test
    func `Int round-trips through argument`() {
        let value = 123
        #expect(Int(argument: value.argument) == 123)
    }

    @Test
    func `A value's argument text parses back to the value`() {
        func returns<Value: Argument.Codable & Equatable>(_ values: Value...) -> Bool {
            values.allSatisfy { Value(argument: $0.argument) == $0 }
        }
        #expect(returns(true, false))
        #expect(returns(Int32.min, 0, .max))
        #expect(returns(Int64.min, 0, .max))
        #expect(returns(UInt.min, .max))
        #expect(returns(UInt16.min, .max))
        #expect(returns(-0.1, Double.leastNonzeroMagnitude, .greatestFiniteMagnitude, .infinity))
        #expect(returns(-0.1, Float.leastNonzeroMagnitude, .greatestFiniteMagnitude, .infinity))
    }

    @Test
    func `UInt parses non-negative`() {
        #expect(UInt(argument: "42") == 42)
        #expect(UInt(argument: "-1") == nil)
    }

    @Test
    func `Cardinal parses a count and refuses a negative one`() {
        #expect(Cardinal(argument: "42") == Cardinal(42))
        #expect(Cardinal(argument: "-1") == nil)
        #expect(Cardinal(argument: Cardinal(7).argument) == Cardinal(7))
    }

    @Test
    func `Int32 parses 32-bit range`() {
        #expect(Int32(argument: "100") == 100)
        #expect(Int32(argument: "-100") == -100)
    }

    @Test
    func `UInt16 parses a port and refuses what is out of its range`() {
        #expect(UInt16(argument: "8080") == 8080)
        #expect(UInt16(argument: "65536") == nil)
        #expect(UInt16(argument: "-1") == nil)
    }

    @Test
    func `Int64 parses 64-bit range`() {
        #expect(Int64(argument: "9223372036854775000") == 9_223_372_036_854_775_000)
    }

    @Test
    func `Bool parses true/false`() {
        #expect(Bool(argument: "true") == true)
        #expect(Bool(argument: "false") == false)
    }

    @Test
    func `Bool returns nil for invalid`() {
        #expect(Bool(argument: "yes") == nil)
        #expect(Bool(argument: "TRUE") == nil)
    }

    @Test
    func `String adopts argv element as-is`() {
        #expect(String(argument: "hello") == "hello")
        #expect(String(argument: "")?.isEmpty == true)
    }

    @Test
    func `String argument is the string itself`() {
        let s = "hello world"
        #expect(s.argument == "hello world")
    }

    @Test
    func `Double parses`() {
        #expect(Double(argument: "3.14") == 3.14)
        #expect(Double(argument: "1e2") == 100.0)
        #expect(Double(argument: "bad") == nil)
    }

    @Test
    func `Float parses`() {
        #expect(Float(argument: "1.5") == 1.5)
        #expect(Float(argument: "bad") == nil)
    }

    @Test
    func `Optional<String> parses non-empty string into .some`() {

        let value: String?? = String?.init(argument: "hello")
        #expect(value == .some(.some("hello")))
    }

    @Test
    func `Optional<String> parses empty string into .some("")`() {

        let value: String?? = String?.init(argument: "")
        #expect(value == .some(.some("")))
    }

    @Test
    func `Optional<Int> parses valid number into .some`() {
        let value: Int?? = Int?.init(argument: "42")
        #expect(value == .some(.some(42)))
    }

    @Test
    func `Optional<Int> returns nil for invalid argv`() {

        let value: Int?? = Int?.init(argument: "not-num")
        #expect(value == .none)
    }

    @Test
    func `Optional<Bool> parses valid bool into .some`() {
        let value: Bool?? = Bool?.init(argument: "true")
        #expect(value == .some(.some(true)))
    }

    @Test
    func `Optional<Double> parses valid decimal into .some`() {
        let value: Double?? = Double?.init(argument: "3.14")
        #expect(value == .some(.some(3.14)))
    }

    @Test
    func `Optional<Int>.argument delegates to wrapped when some`() {
        let value: Int? = 42
        #expect(value.argument == "42")
    }

    @Test
    func `Optional<Int>.argument is empty when none`() {
        let value: Int? = nil
        #expect(value.argument.isEmpty)
    }

    @Test
    func `Optional<String>.argument delegates to wrapped when some`() {
        let value: String? = "hello"
        #expect(value.argument == "hello")
    }

    @Test
    func `Optional round-trips via Codable composition`() {
        let original: Int? = 99
        let argv = original.argument
        let parsed: Int?? = Int?.init(argument: argv)
        #expect(parsed == .some(.some(99)))
    }

    @Test
    func `Optional<Int> conforms to Argument.Codable`() {

        func acceptsCodable<T: Argument.Codable>(_ type: T.Type) -> String {
            "\(type)"
        }
        let typeName = acceptsCodable(Optional<Int>.self)
        #expect(typeName.contains("Optional"))
    }
}
