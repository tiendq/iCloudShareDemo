import Foundation
import SQLiteData

// Ref: https://swiftpackageindex.com/groue/GRDB.swift/v7.12.0/documentation/grdb/databasesharing
func bootstrapDatabase() throws -> any DatabaseWriter {
  var config = Configuration()
  config.busyMode = .timeout(5.0) // Prevent SQLITE_BUSY when multiple processes write.

  config.prepareDatabase { db in
    try db.execute(sql: "PRAGMA journal_mode = WAL") // Keep -wal and -shm files persistent so read-only processes don't fail.

    #if DEBUG
    db.trace { print($0.expandedDescription) }
    #endif
  }

  #if os(iOS)
  let containerID = "group.com.tiendq.iCloudShareDemo"
  #else
  // Xcode 26 does not require Team ID prefix with profile-based app groups similar to iOS.
  let containerID = "group.com.tiendq.iCloudShareDemoMac"
  #endif

  guard let containerURL = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: containerID) else {
    fatalError("Group container could not be resolved.")
  }

  let applicationSupportURL = containerURL.appending(path: "Library/Application Support")

  #if os(iOS)
  // Application Support does not exist on iOS, need to create manually to keep database file path consistent between platforms.
  try! FileManager.default.createDirectory(at: applicationSupportURL, withIntermediateDirectories: true)
  #endif

  let databaseURL = applicationSupportURL.appending(path: "Demo.sqlite")

  // Path must be exactly same system file structure, not encoded.
  let database = try defaultDatabase(path: databaseURL.path(percentEncoded: false), configuration: config) // Concurrent multi-process reads/writes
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
