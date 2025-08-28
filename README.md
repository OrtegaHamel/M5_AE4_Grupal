## Descripción
Este proyecto consiste en la creación y gestión de una base de datos para una librería en línea. La base de datos incluye tablas para clientes, libros, pedidos, detalles de pedidos y pagos. Se aplican restricciones y modificaciones para asegurar la integridad de los datos.

--- 

## Integrantes
- Linwi Vargas
- Natalia Rodríguez
- Álvaro Ortega

---

## Estructura de la Base de Datos
- **Clientes**: Almacena información de los clientes.
- **Libros**: Almacena información de los libros disponibles.
- **Pedidos**: Registra los pedidos realizados por los clientes.
- **Detalles_Pedido**: Detalla los libros incluidos en cada pedido.
- **Pagos**: Registra los pagos realizados por los pedidos.

---

## Restricciones y reglas a seguir:

El campo telefono_cliente debe permitir solo valores numéricos de 10 dígitos.  
El campo correo_cliente debe ser único y no puede ser nulo.  
El campo cantidad_disponible en la tabla Libros no puede ser negativo.  
Los campos id_pedido, id_cliente y id_libro deben ser obligatorios.  
Cada pedido debe estar asociado a un solo cliente y cada detalle de pedido debe referirse a un solo libro.

--

## Modificaciones a realizar en la base de datos:

Cambiar el tipo de dato de telefono_cliente a VARCHAR(20) para permitir más flexibilidad en la entrada de números internacionales  
Modificar el campo precio_libro en Libros para que acepte un valor con hasta 3 decimales (decimales(10,3)) en lugar de dos.  
Actualizar la tabla Pagos para incluir un nuevo campo fecha_confirmacion que registre cuándo se confirma el pago.  
Eliminar la tabla Detalles_Pedido y sus registros cuando se haya confirmado la entrega de todos los libros de un pedido.    
Después de realizar los cambios en la estructura de la base de datos, eliminar la tabla Pagos.    
Truncar la tabla Pedidos para eliminar todos los registros de pedidos. Asegurarse de que esto no afecte la integridad referencial.