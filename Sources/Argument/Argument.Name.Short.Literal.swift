extension Argument.Name.Short {

    public struct Literal: Sendable, Hashable, Equatable {

        public let name: Argument.Name.Short
    }
}

extension Argument.Name.Short.Literal: Swift::ExpressibleByExtendedGraphemeClusterLiteral {

    @inlinable
    public init(extendedGraphemeClusterLiteral character: Character) {
        precondition(Argument.Name.Short.Error(character) == nil)
        self.name = Argument.Name.Short(_unchecked: character)
    }
}
