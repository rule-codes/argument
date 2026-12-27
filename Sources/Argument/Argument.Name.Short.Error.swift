extension Argument.Name.Short {

    public enum Error: Swift::Error, Sendable, Hashable, Equatable {

        case notASCIIAlphanumeric(found: Character)
    }
}

extension Argument.Name.Short.Error {

    @inlinable
    internal init?(_ character: Character) {
        if character.isASCII, character.isLetter || character.isNumber { return nil }
        self = .notASCIIAlphanumeric(found: character)
    }
}
