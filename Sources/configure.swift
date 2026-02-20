import Vapor
import Fluent
import FluentPostgresDriver

func configure(_ app: Application) async throws {
    let configuration = SQLPostgresConfiguration(
        hostname: Environment.get("DB_HOSTNAME") ?? "localhost",
        port: Environment.get("DB_PORT").flatMap(Int.init(_:)) ?? SQLPostgresConfiguration.ianaPortNumber,
        username: Environment.get("DB_USERNAME") ?? "postgres",
        password: Environment.get("DB_PASSWORD") ?? "",
        database: Environment.get("DB_DATABASE") ?? "neto",
        tls: .disable
    )

    app.databases.use(
        .postgres(configuration: configuration),
        as: .psql
    )

    app.migrations.add(CreateUser())
    app.migrations.add(CreateNote())
    app.migrations.add(CreateRole())
    try await app.autoMigrate()

    try routes(app)
}
