-- ARCHIVO DE INSERCIÓN MANUAL PARA OTRA PC
-- Usuario: postgres, Contraseña: 210671
-- Base de datos: inventario_ferreteria

-- Limpiar datos existentes
DELETE FROM inventario_producto;
DELETE FROM inventario_categoria;

-- Reiniciar secuencias
ALTER SEQUENCE inventario_categoria_id_seq RESTART WITH 1;
ALTER SEQUENCE inventario_producto_id_seq RESTART WITH 1;

-- Insertar categorías (basado en los datos exportados)
INSERT INTO inventario_categoria (nombre) VALUES ('MASA');
INSERT INTO inventario_categoria (nombre) VALUES ('PARTE ELECTRICA');
INSERT INTO inventario_categoria (nombre) VALUES ('FRENO');
INSERT INTO inventario_categoria (nombre) VALUES ('MOTOR');
INSERT INTO inventario_categoria (nombre) VALUES ('General');
INSERT INTO inventario_categoria (nombre) VALUES ('REPARO SIN FIN');
INSERT INTO inventario_categoria (nombre) VALUES ('DIFERENCIAL');
INSERT INTO inventario_categoria (nombre) VALUES ('EMBRAGUE');

-- Insertar productos (ejemplo con algunos productos, el script completo se generará automáticamente)
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    'ZM-2902204', 'TUERCA 22-1,5*32MM ALTO', 'TUERCA 22-1,5*32MM ALTO', 'Sin marca', 'UND',
    5, 12000.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'MASA'), 5,
    '', '', 9600.00,
    true, 'Importado desde Excel'
);

-- Nota: Este es solo un ejemplo. El archivo completo se generará con todos los productos.
-- Para usar este archivo:
-- 1. Cópialo a la carpeta datos_para_transferir
-- 2. Ejecuta IMPORTAR_EN_OTRA_PC.bat