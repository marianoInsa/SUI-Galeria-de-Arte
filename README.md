---
# 🖼️ Galería de Arte Descentralizada (Sui/Move Bootcamp)

Este proyecto, `galeria::galeria_arte`, es un módulo de **Move** desarrollado para la **blockchain Sui**.
Su propósito es demostrar el uso fundamental de **objetos Sui** y la **gestión de colecciones de datos descentralizadas**.
---

## 📘 Descripción del Proyecto

El módulo permite al usuario crear y gestionar su propia colección de obras de arte dentro de un único objeto Sui llamado **Galeria**.

### 🧩 Objetos Principales

- **Galeria (Objeto Principal)**

  - Es el objeto Sui que tiene `key` y `store`.
  - Es **transferible** y posee un **UID único**.
  - Actúa como el contenedor principal de la colección.

- **ObraDeArte (Objeto Contenido)**

  - Es una estructura de datos simple (`copy`, `drop`, `store`) que vive dentro de la `Galeria`.
  - Contiene:

    - `titulo`
    - `artista`
    - `precio_sui` (simulado)
    - `vendida` (booleano)

El proyecto cumple con la consigna usando un objeto principal (`Galeria`) y **5 funciones esenciales** para su gestión.

---

## ⚙️ Funciones del Módulo y Uso

Para interactuar con el paquete una vez desplegado, usa la siguiente estructura base en la CLI de Sui:

```bash
sui client call --package ID-DEL-PAQUETE --module galeria_arte --function NOMBRE-DE-LA-FUNCION --args ARGUMENTOS
```

---

### 1. 🏗️ `crear_galeria` (Creación)

**Descripción:**
Crea un nuevo objeto `Galeria` vacío y lo transfiere al remitente de la transacción.
Es el primer paso para inicializar tu colección.

**Ejemplo de uso:**

```bash
sui client call --package <ID-PAQUETE> --module galeria_arte --function crear_galeria
```

---

### 2. 🎨 `agregar_obra` (Inserción)

**Descripción:**
Agrega una nueva `ObraDeArte` a la colección, indexada por un identificador (`u64`) único.

**Argumentos:**

- `galeria`: ID del objeto Galeria (`<ID-GALERIA>`)
- `identificador`: ID único de la obra (ej: `1`, `2`, `101`)
- `titulo`: Título de la obra (ej: `"La Noche Estrellada"`)
- `artista`: Nombre del artista (ej: `"Vincent Van Gogh"`)
- `precio_sui`: Precio inicial en Sui (ej: `500000000`)

**Ejemplo de uso:**

```bash
sui client call --package <ID-PAQUETE> --module galeria_arte --function agregar_obra \
--args <ID-GALERIA> 1 "Atardecer en el Valle" "Carlos Cruz" 100000000
```

---

### 3. 💰 `cambiar_precio` (Actualización 1)

**Descripción:**
Modifica el `precio_sui` de una obra existente.

**Argumentos:**

- `galeria`: ID del objeto Galeria
- `identificador`: ID de la obra a actualizar
- `nuevo_precio`: Nuevo precio en Sui (ej: `250000000`)

**Ejemplo de uso:**

```bash
sui client call --package <ID-PAQUETE> --module galeria_arte --function cambiar_precio \
--args <ID-GALERIA> 1 250000000
```

---

### 4. ✅ `marcar_como_vendida` (Actualización 2)

**Descripción:**
Cambia el estado `vendida` de la obra a `true`.

**Argumentos:**

- `galeria`: ID del objeto Galeria
- `identificador`: ID de la obra a actualizar

**Ejemplo de uso:**

```bash
sui client call --package <ID-PAQUETE> --module galeria_arte --function marcar_como_vendida \
--args <ID-GALERIA> 1
```

---

### 5. 🗑️ `eliminar_obra` (Eliminación 1)

**Descripción:**
Elimina una obra de arte de la colección, liberando el espacio que ocupaba en el objeto `Galeria`.

**Argumentos:**

- `galeria`: ID del objeto Galeria
- `identificador`: ID de la obra a eliminar

**Ejemplo de uso:**

```bash
sui client call --package <ID-PAQUETE> --module galeria_arte --function eliminar_obra \
--args <ID-GALERIA> 1
```

---

### 6. 🗑️ `eliminar_galeria` (Eliminación 2)

**Descripción:**
Es una buena práctica agregar una función para eliminar el objeto principal, es útil para la limpieza.

**Argumentos:**

- `galeria`: ID del objeto Galeria

**Ejemplo de uso:**

```bash
sui client call --package <ID-PAQUETE> --module galeria_arte --function eliminar_galeria \
--args <ID-GALERIA>
```

---

## 🚀 Pasos para el Despliegue (Testnet / Mainnet)

### 1. 🗂️ Organización del Repositorio

Asegúrate de que tu repositorio de GitHub contenga:

- Archivo `Move.toml`
- Carpeta `sources/` con tu código fuente.

---

### 2. 🔧 Compilación (Build)

En la raíz del proyecto, ejecuta:

```bash
sui client build
```

Esto verificará la sintaxis y compilará tu módulo Move.

---

### 3. 🌐 Publicación (Publish)

Una vez compilado correctamente, publica el paquete.

> 💡 En Mainnet necesitarás SUI real para cubrir el `gas-budget`.

```bash
sui client publish --gas-budget 100000000
```

---

### 4. 🆔 Registro del ID

Tras la publicación, la consola mostrará una sección **PUBLISHED OBJECTS**.
El campo `objectId` del paquete será tu:

```
ID-DEL-PAQUETE
```

Guárdalo bien: es la dirección permanente de tu contrato en la red.

---

### 5. 🧩 Interacción

Usa:

- `ID-DEL-PAQUETE` (del paso anterior)
- `ID-GALERIA` (obtenido al llamar a `crear_galeria`)

para comenzar a interactuar con tu galería descentralizada.

---

## 🪙 Autor

**Proyecto desarrollado en el marco del Sui/Move Bootcamp** por _Mariano Insaurralde_.

---
