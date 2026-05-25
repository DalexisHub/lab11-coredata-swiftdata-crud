import SwiftUI
import SwiftData

struct NuevoProducto: View {
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var nombre = ""
    @State private var precio = ""
    @State private var stock = ""
    @State private var categoria = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section("DATOS DEL PRODUCTO") {
                    TextField("Nombre", text: $nombre)
                    
                    TextField("Precio", text: $precio)
                        .keyboardType(.decimalPad)
                    
                    TextField("Stock", text: $stock)
                        .keyboardType(.numberPad)
                    
                    TextField("Categoría", text: $categoria)
                }
                
                Button("Guardar Producto") {
                    guardarProducto()
                }
                .disabled(nombre.isEmpty || precio.isEmpty || stock.isEmpty || categoria.isEmpty)
            }
            .navigationTitle("Nuevo Producto")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    func guardarProducto() {
        let precioDouble = Double(precio) ?? 0.0
        let stockInt = Int(stock) ?? 0
        
        let nuevoProducto = Producto(
            nombre: nombre,
            precio: precioDouble,
            stock: stockInt,
            categoria: categoria
        )
        
        modelContext.insert(nuevoProducto)
        
        do {
            try modelContext.save()
            dismiss()
        } catch {
            print("Error al guardar producto: \(error)")
        }
    }
}

#Preview {
    NuevoProducto()
        .modelContainer(for: Producto.self, inMemory: true)
}
