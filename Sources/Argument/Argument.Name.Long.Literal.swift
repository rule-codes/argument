extension Argument.Name.Long {

    public struct Literal: Sendable, Hashable, Equatable {

        public let name: Argument.Name.Long
    }
}

extension Argument.Name.Long.Literal: Swift::ExpressibleByStringLiteral {

    @inlinable
    public init(stringLiteral string: String) {
        precondition(Argument.Name.Long.Error(string) == nil)
        self.name = Argument.Name.Long(_unchecked: string)
    }
}
