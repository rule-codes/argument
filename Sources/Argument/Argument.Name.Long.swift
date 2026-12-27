extension Argument.Name {

    public struct Long: Sendable, Hashable, Equatable {

        public let string: String

        @inlinable
        public init(_unchecked string: String) {
            self.string = string
        }
    }
}

extension Argument.Name.Long {

    @inlinable
    public init(_ string: String) throws(Error) {
        if let error = Error(string) { throw error }
        self.init(_unchecked: string)
    }
}

extension Argument.Name.Long {

    @inlinable
    public static func literal(_ name: Literal) -> Argument.Name.Long {
        name.name
    }
}
