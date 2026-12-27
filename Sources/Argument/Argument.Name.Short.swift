extension Argument.Name {

    public struct Short: Sendable, Hashable, Equatable {

        public let character: Character

        @inlinable
        public init(_unchecked character: Character) {
            self.character = character
        }
    }
}

extension Argument.Name.Short {

    @inlinable
    public init(_ character: Character) throws(Error) {
        if let error = Error(character) { throw error }
        self.init(_unchecked: character)
    }
}

extension Argument.Name.Short {

    @inlinable
    public static func literal(_ name: Literal) -> Argument.Name.Short {
        name.name
    }
}
