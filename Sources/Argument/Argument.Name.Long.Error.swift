extension Argument.Name.Long {

    public enum Error: Swift::Error, Sendable, Hashable, Equatable {

        case empty

        case doesNotStartWithLetter(found: Character)

        case invalidCharacter(found: Character)
    }
}

extension Argument.Name.Long.Error {

    @inlinable
    internal init?(_ string: String) {
        guard let first = string.first else {
            self = .empty
            return
        }
        guard first.isASCII, first.isLetter else {
            self = .doesNotStartWithLetter(found: first)
            return
        }
        for character in string.dropFirst() {
            guard character.isASCII, character.isLetter || character.isNumber || character == "-" else {
                self = .invalidCharacter(found: character)
                return
            }
        }
        return nil
    }
}
