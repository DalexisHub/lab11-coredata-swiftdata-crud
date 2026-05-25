import SwiftUI
import SwiftData

@main
struct Actividad02SwiftDataApp: App {

    var body: some Scene {
        WindowGroup {
            ProductoView()
        }
        .modelContainer(ModeloContainerProvider.shared.container)
    }
}
