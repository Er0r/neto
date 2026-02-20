import Vapor

func routes(_ app: Application) throws {
    app.get { _ in
        "Neto API is running."
    }

    try app.register(collection: NoteController())
}
