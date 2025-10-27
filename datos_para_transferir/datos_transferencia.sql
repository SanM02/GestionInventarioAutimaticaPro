-- Archivo de transferencia de datos - Inventario Ferretería
-- Generado el: 2025-10-02 03:08:47.468908
-- INSTRUCCIONES: Ejecutar este archivo en la base de datos de destino

-- Limpiar datos existentes
DELETE FROM inventario_producto;
DELETE FROM inventario_categoria;

-- Reiniciar secuencias
ALTER SEQUENCE inventario_categoria_id_seq RESTART WITH 1;
ALTER SEQUENCE inventario_producto_id_seq RESTART WITH 1;

-- Insertar categorías
INSERT INTO inventario_categoria (nombre) VALUES ('MASA');
INSERT INTO inventario_categoria (nombre) VALUES ('PARTE ELECTRICA');
INSERT INTO inventario_categoria (nombre) VALUES ('FRENO');
INSERT INTO inventario_categoria (nombre) VALUES ('MOTOR');
INSERT INTO inventario_categoria (nombre) VALUES ('General');
INSERT INTO inventario_categoria (nombre) VALUES ('REPARO SIN FIN');
INSERT INTO inventario_categoria (nombre) VALUES ('DIFERENCIAL');
INSERT INTO inventario_categoria (nombre) VALUES ('EMBRAGUE');

-- Insertar productos
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    'ZM-2902204', 'TUERCA 22-1,5*32MM ALTO', 'TUERCA PRISIONERO DE RUEDA ALTO', 'ZM', 'UND',
    30, 12000.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'MASA'), 5,
    'MERCEDES BENZ', 'PASILLO 2 13', 8010.00,
    true, 'KA AGUY RORY S.A'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    'ZM-4002229', 'PRISIONERO DELANTERO. MB 1313/1318 22*77/32', 'TUERCA PRISIONERO DE RUEDA DEL.', 'ZM', 'UND',
    30, 24000.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'MASA'), 5,
    'MERCEDES BENZ', 'PASILLO 2 13', 14670.00,
    true, 'KA AGUY RORY S.A'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    'ZM-4002224', 'PRISIONERO TRASERO. MB. MOD. NOV PICUDO 22X98', 'TUERCA PRISIONERO TRAS.', 'ZM', 'UND',
    48, 25000.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'MASA'), 5,
    'MERCEDES BENZ', 'PASILLO 2 13', 16200.00,
    true, 'KA AGUY RORY S.A'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    '104-0105', 'BENDIX BZM MB', 'BENDIX DE ARRANQUE', 'ZM', 'UND',
    2, 75000.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'PARTE ELECTRICA'), 1,
    'MERCEDES BENZ', 'PASILLO 1 1', 52365.00,
    true, 'ELECTRODIESEL'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    '25-531', 'AUTOMATICO ZM 12V MB', 'AUTOMATICO DE ARRANQUE', 'ZM', 'UND',
    2, 180000.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'PARTE ELECTRICA'), 1,
    'MERCEDES BENZ', 'PASILLO 1 1', 139215.00,
    true, 'ELECTRODIESEL'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    '25-536', 'AUTOMATICO ZM 24V MB', 'AUTOMATICO DE ARRANQUE', 'ZM', 'UND',
    2, 180000.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'PARTE ELECTRICA'), 1,
    'MERCEDES BENZ', 'PASILLO 1 1', 139215.00,
    true, 'ELECTRODIESEL'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    'C3844231410', 'MB/185X FIBRA', 'FIBRA 185X', 'FRASLE', 'UND',
    5, 380000.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'FRENO'), 1,
    'MERCEDES BENZ', 'PASILLO 1 4', 263250.00,
    true, 'CONDOR SACI'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    '88233', '(MHAA0420010-STD) ARO COMPRESOR', 'ARO COMPRESOR', 'MAHLE', 'UND',
    5, 90000.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'MOTOR'), 1,
    'MERCEDES BENZ', 'PASILLO 1 8', 62381.00,
    true, 'SUPPLY SA'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    'AT078', '(EATVS1814) VALVULA', 'VALVULA', 'EATON', 'UND',
    2, 56348.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'MOTOR'), 1,
    'MERCEDES BENZ', 'PASILLO 3 20', 34444.00,
    true, 'SUPPLY SA'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    'AT063', '(EATVS2535) VALVULA', 'VALVULA', 'EATON', 'UND',
    2, 61470.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'MOTOR'), 1,
    'MERCEDES BENZ', 'PASILLO 3 20', 43029.00,
    true, 'SUPPLY SA'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    '12909-QA-2035C', 'REPARO SECADOR DE AIRE VALVULA APU', 'REPARO VALVULA APU', 'QUINELATO', 'UND',
    10, 136500.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'General'), 1,
    'MERCEDES BENZ', 'PASILLO 2 7', 105000.00,
    true, 'IMP. SCABENZ SRL'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    '38125-CX-33810', 'REPARO SINFÍN DIRECCIÓN HIDRAULICA', 'REPARO SINFÍN', 'APC', 'UND',
    4, 286000.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'REPARO SIN FIN'), 1,
    'MERCEDES BENZ', 'PASILLO 1 12', 220000.00,
    true, 'TOYO-BENZ SRL'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    '38126-CX-33811', 'REPARO SINFÍN DIRECCIÓN HIDRAULICA', 'REPARO SINFÍN', 'APC', 'UND',
    2, 279500.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'REPARO SIN FIN'), 1,
    'MERCEDES BENZ', 'PASILLO 1 12', 215000.00,
    true, 'TOYO-BENZ SRL'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    '11276-SE-1584', 'PALIER 1113 (BRAS.) 38 EST. 16F', 'EJE PALIER', 'MSPAR', 'UND',
    2, 587600.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'DIFERENCIAL'), 1,
    'MERCEDES BENZ', '', 452000.00,
    true, 'TOYO-BENZ SRL'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    '13666-MX-427', 'PLANETARIO DIFERENCIAL MB1313-2013', 'PLANETARIO DIFERENCIAL', 'MAXGEAR', 'UND',
    4, 299000.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'DIFERENCIAL'), 1,
    'MERCEDES BENZ', 'PASILLO 1 8', 230000.00,
    true, 'TOYO-BENZ SRL'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    '49-214810X100', 'FUSIBLE FICHA 10A', 'FUSIBLE 10A', 'Sin marca', 'UND',
    50, 2000.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'PARTE ELECTRICA'), 3,
    'MERCEDES BENZ', 'PASILLO 3 8', 1456.00,
    true, 'ELECTRODIESEL'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    '49-214815X100', 'FUSIBLE FICHA 15A', 'FUSIBLE 15A', 'Sin marca', 'UND',
    30, 2000.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'PARTE ELECTRICA'), 3,
    'MERCEDES BENZ', 'PASILLO 1 1', 1456.00,
    true, 'ELECTRODIESEL'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    '49-8255/43X10', 'FOCO H4 24V 75/70W P43T BASE ESTRELLA', 'FOCO 24V BASE ESTRELLA', 'Sin marca', 'UND',
    1, 345355.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'PARTE ELECTRICA'), 1,
    'MERCEDES BENZ', 'PASILLO 1 2', 265658.00,
    true, 'ELECTRODIESEL'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    'C3640300360', 'JUEGO. CASQUILLO BIELA', 'CASQUILLO BIELA', 'MAHLE', 'UND',
    1, 302814.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'MOTOR'), 1,
    'MERCEDES BENZ', 'PASILLO 3 19', 242251.00,
    true, 'CONDOR SACI'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    'C3844231310', 'MB/185 STD', 'FIBRA 185 STD', 'FRASLE', 'UND',
    2, 307500.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'FRENO'), 1,
    'MERCEDES BENZ', '', 246000.00,
    true, 'CONDOR SACI'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    'C3844231510', 'MB/185XX', 'FIBRA 185XX', 'FRASLE', 'UND',
    2, 363750.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'FRENO'), 1,
    'MERCEDES BENZ', '', 291000.00,
    true, 'CONDOR SACI'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    'C0004306260', 'JUEGO. REP. VALV. PEDAL', 'REP. VALVULA PEDAL', 'WABCO', 'UND',
    5, 213750.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'EMBRAGUE'), 1,
    'MERCEDES BENZ', 'PASILLO 1 10', 267188.00,
    true, 'CONDOR SACI'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    'C0012955607', 'SERVO EMBRAGUE', 'SERVO DE EMBRAGUE', 'WABCO', 'UND',
    2, 865512.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'EMBRAGUE'), 1,
    'MERCEDES BENZ', '', 1081875.00,
    true, 'CONDOR SACI'
);
INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    'C3764233810', 'MB/183XXX FIBRA', 'FIBRA 183XXX', 'FRASLE', 'UND',
    2, 253500.00, 0.00, 0.00,
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = 'FRENO'), 1,
    'MERCEDES BENZ', '', 316875.00,
    true, 'CONDOR SACI'
);

-- Datos transferidos exitosamente
-- Total de productos: 24
