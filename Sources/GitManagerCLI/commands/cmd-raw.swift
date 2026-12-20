import Arguments
import Foundation
import Interfaces

enum RawCommand: RunnableArgumentCommand {
    static let name = "raw"

    static func components() throws -> [CommandComponentLowerable] {
        [
            about("Pass raw arguments to git in the current repo. Put -- before them when one starts with a dash, so gm doesn't read it as its own option."),
            arg(
                "arguments",
                as: String.self,
                arity: .variadic,
                help: "Arguments passed to git."
            ),
            example(
                "gm raw -- log --oneline -5",
                description: "Run git log --oneline -5."
            ),
            example(
                "gm raw branch",
                description: "Arguments without a dash need no --."
            ),
        ]
    }

    static func run(
        _ invocation: ParsedInvocation
    ) async throws {
        // everything after `--` is git's too, as it is
        let arguments = try invocation.values(
            "arguments",
            as: String.self
        ) + invocation.passthrough

        guard !arguments.isEmpty else {
            throw GitManagerError.unsafeSync(
                "raw requires git arguments."
            )
        }

        GitManagerRenderer.command(
            "git \(arguments.joined(separator: " "))"
        )

        let output = try await GitManagerAction.raw(
            arguments,
            at: GitManagerCLI.currentDirectory
        )

        GitManagerRenderer.output(
            output
        )
    }
}
