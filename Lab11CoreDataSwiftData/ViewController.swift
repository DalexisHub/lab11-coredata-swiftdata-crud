//
//  ViewController.swift
//  Lab11CoreDataSwiftData
//
//  Created by Alexis on 25/05/26.
//

import UIKit
import CoreData

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var TablaContacto: UITableView!

    var contactos = [Contacto]()

    override func viewDidLoad() {
        super.viewDidLoad()

        TablaContacto.delegate = self
        TablaContacto.dataSource = self

        cargarInfoCoreData()
    }

    // Conexión con Core Data
    func conexion() -> NSManagedObjectContext {
        let delegate = UIApplication.shared.delegate as! AppDelegate
        return delegate.persistentContainer.viewContext
    }

    // Cantidad de filas en la tabla
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return contactos.count
    }

    // Diseño de cada celda
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let celda = TablaContacto.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)

        celda.textLabel?.text = contactos[indexPath.row].nombre

        celda.detailTextLabel?.text = "\(contactos[indexPath.row].telefono ?? "") | \(contactos[indexPath.row].direccion ?? "")"

        return celda
    }

    // Botón para agregar contacto
    @IBAction func agregarContacto(_ sender: UIBarButtonItem) {

        let alert = UIAlertController(
            title: "Agregar Contacto",
            message: "Nuevo Contacto",
            preferredStyle: .alert
        )

        alert.addTextField { nombreAlert in
            nombreAlert.placeholder = "Nombre"
        }

        alert.addTextField { telefonoAlert in
            telefonoAlert.placeholder = "Teléfono"
        }

        alert.addTextField { direccionAlert in
            direccionAlert.placeholder = "Dirección"
        }

        let actionAceptar = UIAlertAction(title: "Aceptar", style: .default) { _ in

            guard let nombreAlert = alert.textFields?[0].text else { return }
            guard let telefonoAlert = alert.textFields?[1].text else { return }
            guard let direccionAlert = alert.textFields?[2].text else { return }

            let contexto = self.conexion()

            let entidadContacto = NSEntityDescription.insertNewObject(
                forEntityName: "Contacto",
                into: contexto
            ) as! Contacto

            entidadContacto.nombre = nombreAlert
            entidadContacto.telefono = telefonoAlert
            entidadContacto.direccion = direccionAlert

            do {
                try contexto.save()
                self.cargarInfoCoreData()
            } catch _ as NSError {
                print("Error al guardar el dato")
            }

            self.TablaContacto.reloadData()
        }

        let actionCancelar = UIAlertAction(title: "Cancelar", style: .default, handler: nil)

        alert.addAction(actionAceptar)
        alert.addAction(actionCancelar)

        present(alert, animated: true, completion: nil)
    }

    // Cargar datos guardados en Core Data
    func cargarInfoCoreData() {

        let contexto = conexion()

        let fetchRequest: NSFetchRequest<Contacto> = Contacto.fetchRequest()

        do {
            contactos = try contexto.fetch(fetchRequest)
        } catch _ as NSError {
            print("Error al cargar la BD")
        }
    }

    // Eliminar contacto
    func eliminarContacto(at indexPath: IndexPath) {

        let contexto = conexion()

        let contactoEliminar = contactos[indexPath.row]

        contexto.delete(contactoEliminar)

        do {
            try contexto.save()

            contactos.remove(at: indexPath.row)

            TablaContacto.deleteRows(at: [indexPath], with: .automatic)

        } catch {
            print("Error al eliminar: \(error)")
        }
    }

    // Permite eliminar deslizando hacia la izquierda
    func tableView(
        _ tableView: UITableView,
        commit editingStyle: UITableViewCell.EditingStyle,
        forRowAt indexPath: IndexPath
    ) {
        if editingStyle == .delete {
            eliminarContacto(at: indexPath)
        }
    }
}
