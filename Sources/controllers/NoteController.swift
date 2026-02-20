import Vapor
import Fluent

struct NoteController: RouteCollection {
    func boot(routes: RoutesBuilder) throws {
        let notes = routes.grouped("notes")
        notes.get(use: index)
    }

    func index(req: Request) async throws -> [Note] {
        try await Note.query(on: req.db).all()
    }
}
