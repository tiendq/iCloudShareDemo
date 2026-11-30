import Foundation
import SQLiteData

@Table("items")
struct Item: Identifiable {
  let id: UUID
  var timestamp: Date
}
