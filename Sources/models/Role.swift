import Fluent
import Foundation
import Vapor

final class Role: Model, Content, @unchecked Sendable {
    static let schema = "roles"
    
    @ID(key: .id)
    var id: UUID?

    @Parent(key: "note_id")
    var note: Note

    @Parent(key: "user_id")
    var user: User

    @Enum(key: "permission")
    var permission: Permission

    enum Permission: String, Codable, CaseIterable {
        case admin
        case viewer
        case moderator
    }

    init() { }

    init(id: UUID? = nil, noteID: Note.IDValue, userID: User.IDValue, permission: Permission) {
        self.id = id
        self.$note.id = noteID
        self.$user.id = userID
        self.permission = permission
    }
}
