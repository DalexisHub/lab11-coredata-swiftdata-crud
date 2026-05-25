import SwiftUI
import SwiftData

struct EditarProducto: View {
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    var producto: Producto
    
    @State private var nombre: String
    @State private var precio: String
    @State private var stock: String
    @State private var categoria: String
    
    init(producto: Producto) {
        self.producto = producto
        _nombre = State(initialValue: producto.nombre)
        _precio = State(initialValue: String(producto.precio))
        _stock = State(initialValue: String(producto.stock))
        _categoria = State(initialValue: producto.categoria)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("EDITAR PRODUCTO") {
                    TextField("Nombre", text: $nombre)
                    
                    TextField("Precio", text: $precio)
                        .keyboardType(.decimalPad)
                    
                    TextField("Stock", text: $stock)
                        .keyboardType(.numberPad)
                    
                    TextField("Categoría", text: $categoria)
                }
                
                Button("Actualizar Producto") {
                    actualizarProducto()
                }
                .disabled(nombre.isEmpty || precio.isEmpty || stock.isEmpty || categoria.isEmpty)
            }
            .navigationTitle("Editar Producto")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    func actualizarProducto() {
        producto.nombre = nombre
        producto.precio = Double(precio) ?? 0.0
        producto.stock = Int(stock) ?? 0
        producto.categoria = categoria
        
        do {
            try modelContext.save()
            dismiss()
        } catch {
            print("Error al actualizar producto: \(error)")
        }
    }
}
