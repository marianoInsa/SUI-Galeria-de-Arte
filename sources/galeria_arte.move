module galeria::galeria_arte {
    // Importaciones
    use sui::vec_map::{Self, VecMap};
    use sui::object::{Self, UID};
    use sui::transfer;
    use sui::tx_context::{Self, TxContext};
    use std::string::String;

    // --- 1. Estructuras de Datos (Objetos) ---

    /// Objeto principal (Sui Object): Contiene la coleccion de obras de arte
    public struct Galeria has key, store {
        id: UID,
        obras: VecMap<u64, ObraDeArte>,
    }

    /// Representacion de una obra de arte: Es un dato, no un Sui Object
    public struct ObraDeArte has copy, drop, store {
        titulo: String,
        artista: String,
        precio_sui: u64,
        vendida: bool,
    }

    // --- 2. Manejo de Errores ---
    const EObraYaExiste: u64 = 101;
    const EObraNoExiste: u64 = 102;

    // --- 3. Entry Functions ---

    /// Funcion 1: Crea un objeto Galeria y lo transfiere al sender (creador de la transaccion)
    #[allow(lint(self_transfer))]
    public fun crear_galeria(ctx: &mut TxContext) {
        let obras = vec_map::empty();

        let galeria = Galeria {
            id: object::new(ctx),
            obras,
        };

        // Transferencia
        transfer::transfer(galeria, tx_context::sender(ctx));
    }

    /// Funcion 2: Agrega una nueva obra a la coleccion de la Galeria
    public fun agregar_obra(
        galeria: &mut Galeria,
        identificador: u64,
        titulo: String,
        artista: String,
        precio_sui: u64,
    ) {
        // Validacion que la obra no exista
        assert!(!galeria.obras.contains(&identificador), EObraYaExiste);

        let obra = ObraDeArte {
            titulo,
            artista,
            precio_sui,
            vendida: false,
        };

        galeria.obras.insert(identificador, obra);
    }

    /// Funcion 3: Cambia el precio de una obra de arte existente
    public fun cambiar_precio(
        galeria: &mut Galeria,
        identificador: u64,
        nuevo_precio: u64
    ) {
        // Validacion que la obra exista
        assert!(galeria.obras.contains(&identificador), EObraNoExiste);

        let obra_actual = galeria.obras.get_mut(&identificador);
        obra_actual.precio_sui = nuevo_precio;
    }

    /// Funcion 4: Marca una obra de arte como vendida
    public fun marcar_como_vendida(
        galeria: &mut Galeria,
        identificador: u64
    ) {
        // Validacion que la obra exista
        assert!(galeria.obras.contains(&identificador), EObraNoExiste);

        let obra_actual = galeria.obras.get_mut(&identificador);
        obra_actual.vendida = true;
    }

    /// Funcion 5: Elimina una obra de arte de la coleccion
    public fun eliminar_obra(
        galeria: &mut Galeria,
        identificador: u64
    ) {
        // Validacion que la obra exista
        assert!(galeria.obras.contains(&identificador), EObraNoExiste);

        galeria.obras.remove(&identificador);
    }

    // Funcion extra: Eliminar el objeto principal
    public fun eliminar_galeria(galeria: Galeria) {
        let Galeria { id, obras } = galeria;

        vec_map::destroy_empty(obras);
        id.delete();
    }
}