# argument

Use this package when you need the vocabulary for describing a command line, not a parser: you declare positionals, options, flags, groups and subcommands as values, collect them in an Argument.Schema.Definition<Root, Nodes> (written with its Argument.Schema.Builder block, which chains the nodes into Argument.Schema.Pair values), and...

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/argument", branch: "main")`
- `.product(name: "Argument", package: "argument")`
- `.product(name: "Argument Test Support", package: "argument")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Argument` (library)
- `Argument Test Support` (library)

## Traits

- `Diagnostic`
- `Index`
- `Tagged`
- `Finite`
- `Text`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Argument

- `Argument` (enum)
- `Argument.Arity` (enum)
- `Argument.Codable` (protocol)
- `Argument.Environment` (enum)
- `Argument.Environment.Variable` (enum)
- `Argument.Environment.Variable.Name` (typealias)
- `Argument.Error` (enum)
- `Argument.Flag` (struct)
- `Argument.Flag.Enumerable` (protocol)
- `Argument.Group` (struct)
- `Argument.Help` (struct)
- `Argument.Name` (enum)
- `Argument.Name.Long` (struct)
- `Argument.Name.Long.Error` (enum)
- `Argument.Name.Long.Literal` (struct)
- `Argument.Name.Short` (struct)
- `Argument.Name.Short.Error` (enum)
- `Argument.Name.Short.Literal` (struct)
- `Argument.Option` (struct)
- `Argument.Parseable` (protocol)
- `Argument.Position` (struct)
- `Argument.Positional` (struct)
- `Argument.Schema` (enum)
- `Argument.Schema.Builder` (enum)
- `Argument.Schema.Definition` (struct)
- `Argument.Schema.Empty` (struct)
- `Argument.Schema.Node` (protocol)
- `Argument.Schema.Visitor` (protocol)
- `Argument.Serializable` (protocol)
- `Argument.Subcommand` (struct)
- `Argument.Subcommand.Choice` (struct)
- `Argument.Token` (struct)
- `Argument.Token.Kind` (enum)
- `Argument.Visibility` (enum)

### Argument_Test_Support

- `Argument.Schema.Recording` (struct)
- `Argument.Schema.Recording.Event` (enum)
- `Argument.Schema.Recording.Failure` (typealias)
