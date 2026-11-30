import Foundation

func test() {
  if let containerURL = FileManager.default.url(forUbiquityContainerIdentifier: "iCloud.sample.tiendq.iCloudShareDemo") {
    let documentsURL = containerURL.appendingPathComponent("Documents")

    // Read/write files here using NSFileCoordinator
  }
}
