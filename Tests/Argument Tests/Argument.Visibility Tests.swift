import Testing

@testable import Argument

enum `Argument.Visibility Tests` {}

extension `Argument.Visibility Tests` {
    @Suite
    struct `Argument visibility cases remain distinct` {
        @Suite struct Unit {
            @Test func `Visible and hidden visibility cases differ`() {
                #expect(Argument.Visibility.visible != Argument.Visibility.hidden)
            }
        }

        @Suite struct `Edge Case` {}

        @Suite struct Integration {}
    }
}
