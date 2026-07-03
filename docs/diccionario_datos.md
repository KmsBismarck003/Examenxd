# Diccionario de Datos - DWUTVTVentas

## DimCliente
| Columna | Tipo | Descripción |
|---------|------|-------------|
| IdClienteSK | INT (PK) | Llave subrogada autogenerada. |
| IdClienteOrigen | INT | Llave original del sistema fuente. |
| NombreCompleto | VARCHAR(100) | Nombre del cliente en mayúsculas. |
| Email | VARCHAR(150) | Correo electrónico del cliente. |
| Telefono | VARCHAR(20) | Teléfono de contacto. |
| FechaCarga | DATETIME | Fecha en la que se insertó el registro. |

## DimProducto
| Columna | Tipo | Descripción |
|---------|------|-------------|
| IdProductoSK | INT (PK) | Llave subrogada autogenerada. |
| IdProductoOrigen | INT | Llave original del sistema fuente. |
| NombreProducto | VARCHAR(150) | Nombre comercial del producto. |
| Categoria | VARCHAR(100) | Categoría validada (Ej. Computo, Accesorios). |
| Precio | DECIMAL(12,2) | Precio unitario de venta. |
| Costo | DECIMAL(12,2) | Costo de adquisición. |
| FechaCarga | DATETIME | Fecha en la que se insertó el registro. |

## FactVentas
| Columna | Tipo | Descripción |
|---------|------|-------------|
| IdVenta | INT (PK) | Identificador único de la venta. |
| IdClienteSK | INT (FK) | Referencia al cliente. |
| IdProductoSK | INT (FK) | Referencia al producto. |
| Cantidad | INT | Número de unidades vendidas. |
| PrecioUnitario | DECIMAL(12,2) | Precio al momento de la venta. |
| Subtotal | DECIMAL(12,2) | Cantidad * PrecioUnitario. |
| IVA | DECIMAL(12,2) | Subtotal * 0.16. |
| Total | DECIMAL(12,2) | Subtotal + IVA. |
| FechaVenta | DATE | Fecha en que ocurrió la transacción. |
| Sucursal | VARCHAR(100) | Sucursal donde se realizó la venta. |
