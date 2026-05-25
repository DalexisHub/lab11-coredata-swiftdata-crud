import SwiftUI
import SwiftData

struct ProductoView: View {
    
    @Environment(\.modelContext) private var modelContext
    
    @Query(sort: \Producto.nombre) private var productos: [Producto]
    
    @State private var mostrarNuevoProducto = false
    @State private var productoEditar: Producto?
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(productos) { producto in
                    ZStack(alignment: .bottomLeading) {
                        
                        Image("fondoProducto")
                            .resizable()
                            .scaledToFill()
                            .frame(height: 170)
                            .clipped()
                        
                        LinearGradient(
                            colors: [
                                .black.opacity(0.80),
                                .black.opacity(0.25),
                                .clear
                            ],
                            startPoint: .bottom,
                            endPoint: .top
                        )
                        
                        VStack(alignment: .leading, spacing: 6) {
                            Text(producto.nombre)
                                .font(.headline)
                                .foregroundStyle(.white)
                            
                            Text("Categoría: \(producto.categoria)")
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.9))
                            
                            Text("Precio: S/ \(producto.precio, specifier: "%.2f")")
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.9))
                            
                            Text("Stock: \(producto.stock)")
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.9))
                        }
                        .padding()
                    }
                    .frame(height: 170)
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .shadow(radius: 5)
                    .padding(.vertical, 6)
                    .swipeActions(edge: .trailing) {
                        Button(role: .destructive) {
                            eliminarProducto(producto)
                        } label: {
                            Label("Eliminar", systemImage: "trash")
                        }
                        
                        Button {
                            productoEditar = producto
                        } label: {
                            Label("Editar", systemImage: "pencil")
                        }
                        .tint(.blue)
                    }
                }
            }
            .navigationTitle("Productos")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        mostrarNuevoProducto = true
                    } label: {
                        Label("Nuevo Producto", systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $mostrarNuevoProducto) {
                NuevoProducto()
            }
            .sheet(item: $productoEditar) { producto in
                EditarProducto(producto: producto)
            }
        }
    }
    
    func eliminarProducto(_ producto: Producto) {
        modelContext.delete(producto)
        
        do {
            try modelContext.save()
        } catch {
            print("Error al eliminar producto: \(error)")
        }
    }
}

#Preview {
    ProductoView()
        .modelContainer(for: Producto.self, inMemory: true)
}
