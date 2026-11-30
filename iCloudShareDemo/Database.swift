import Foundation
import SQLiteData

func bootstrapDatabase() throws -> any DatabaseWriter {
  var config = Configuration()

  #if DEBUG
  config.prepareDatabase { db in
    db.trace {
      print($0.expandedDescription)
    }
  }
  #endif

  let database = try defaultDatabase(configuration: config)
  print("Connected to database \(database.path)")

  var migrator = DatabaseMigrator()

  #if DEBUG
  migrator.eraseDatabaseOnSchemaChange = true
  #endif

  migrator.registerMigration("Create tables") { db in
    try #sql(
      """
      CREATE TABLE items (
        id TEXT PRIMARY KEY NOT NULL ON CONFLICT REPLACE DEFAULT (uuid()),
        timestamp TEXT NOT NULL
      ) STRICT
      """
    )
    .execute(db)
  }

  try migrator.migrate(database)
  return database
}
