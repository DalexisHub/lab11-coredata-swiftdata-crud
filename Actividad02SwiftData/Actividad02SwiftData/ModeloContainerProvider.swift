import Foundation
import SwiftData

@MainActor
class ModeloContainerProvider {

    static let shared = ModeloContainerProvider()

    let container: ModelContainer

    private init() {

        let schema = Schema([
            Alumno.self,
            Producto.self
        ])

        let config = ModelConfiguration(
            "AlumnoData",
            schema: schema,
            isStoredInMemoryOnly: false
        )

        do {
            container = try ModelContainer(
                for: schema,
                configurations: [config]
            )
        } catch {
            fatalError("Error al inicializar ModelContainer: \(error)")
        }
    }
}
