import Fluent

struct CreateNote: AsyncMigration {
    func prepare(on database: Database) async throws {
        try await database.schema("notes")
            .id()
            .field("title", .string, .required)
            .field("content", .string, .required)
            .field("created_at", .datetime, .required)
            .field("updated_at", .datetime, .required)
            .field("tags", .array(of: .string), .required)
            .field("is_favorite", .bool, .required)
            .field("reminder_date", .datetime)
            .create()
    }
    
    func revert(on database: Database) async throws {
        try await database.schema("notes").delete()
    }
}