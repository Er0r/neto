import Fluent
import Foundation
import Vapor

final class Note: Model, Content, @unchecked Sendable {
    static let schema = "notes"
    
    @ID(key: .id)
    var id: UUID?
    
    @Field(key: "title")
    var title: String
    
    @Field(key: "content")
    var content: String
    
    @Field(key: "created_at")
    var createdAt: Date
    
    @Field(key: "updated_at")
    var updatedAt: Date

    @Field(key: "tags")
    var tags: [String]

    @Field(key: "is_favorite")
    var isFavorite: Bool

    @Field(key: "reminder_date")
    var reminderDate: Date?

    @Children(for: \.$note)
    var roles: [Role]
    
    init() { }
    
    init(id: UUID? = nil, title: String, content: String, createdAt: Date = Date(), updatedAt: Date = Date(), tags: [String] = [], isFavorite: Bool = false, reminderDate: Date? = nil) {
        self.id = id
        self.title = title
        self.content = content
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.tags = tags
        self.isFavorite = isFavorite
        self.reminderDate = reminderDate
    }
}
