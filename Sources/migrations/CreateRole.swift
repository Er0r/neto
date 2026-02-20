import Fluent

struct CreateRole: AsyncMigration {
    func prepare(on database: Database) async throws {
        let permissionEnum = try await database.enum("permission")
            .case("admin")
            .case("viewer")
            .case("moderator")
            .create()

        try await database.schema("roles")
            .id()
            .field("note_id", .uuid, .required, .references("notes", "id", onDelete: .cascade))
            .field("user_id", .uuid, .required, .references("users", "id", onDelete: .cascade))
            .field("permission", permissionEnum, .required)
            .unique(on: "note_id", "user_id")
            .create()
    }

    func revert(on database: Database) async throws {
        try await database.schema("roles").delete()
        try await database.enum("permission").delete()
    }
}
