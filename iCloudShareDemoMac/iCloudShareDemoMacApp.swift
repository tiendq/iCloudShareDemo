import SwiftUI
import SQLiteData

@main
struct iCloudShareDemoMacApp: App {
  var body: some Scene {
    WindowGroup {
      ContentView()
    }
  }

  init() {
    print("documentsDirectory: \(URL.documentsDirectory.path(percentEncoded: false))")
    print("applicationSupportDirectory: \(URL.applicationSupportDirectory.path(percentEncoded: false))")

    prepareDependencies {
      $0.defaultDatabase = try! bootstrapDatabase()
      $0.defaultSyncEngine = try! SyncEngine(for: $0.defaultDatabase, tables: Item.self)
    }
  }
}

