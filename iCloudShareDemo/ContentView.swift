import SwiftUI
import SQLiteData

struct ContentView: View {
  @Dependency(\.defaultDatabase) var database
  @FetchAll(Item.order { $0.timestamp.desc(nulls: .last) }, animation: .default) var items: [Item]

  var body: some View {
    NavigationSplitView {
      List {
        ForEach(items) { item in
          NavigationLink {
            Text("Item at \(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))")
          } label: {
            Text(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))
          }
        }
        .onDelete(perform: deleteItems)
      }
      .toolbar {
        ToolbarItem(placement: .navigationBarTrailing) {
          EditButton()
        }
        ToolbarItem {
          Button(action: addItem) {
            Label("Add Item", systemImage: "plus")
          }
        }
      }
    } detail: {
      Text("Select an item")
    }
  }

  func addItem() {
    let item = Item.Draft(timestamp: Date())

    withErrorReporting {
      try database.write { db in
        try Item.upsert { item }
          .execute(db)
      }
    }
  }

  func deleteItems(offsets: IndexSet) {
    withErrorReporting {
      try database.write { db in
        for index in offsets {
          try Item.find(items[index].id)
            .delete()
            .execute(db)
        }
      }
    }
  }
}

#Preview {
  let _ = prepareDependencies {
    $0.defaultDatabase = try! bootstrapDatabase()
  }

  ContentView()
}
