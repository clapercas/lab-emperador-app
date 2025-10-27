-- Active: 1755824872394@@localhost@5432@product
-- ...existing code...

INSERT INTO category (id, name, description) VALUES (nextval('category_seq'), 'Laptops', 'Portátiles y ultrabooks');
INSERT INTO category (id, name, description) VALUES (nextval('category_seq'), 'Desktops', 'Computadoras de escritorio');
INSERT INTO category (id, name, description) VALUES (nextval('category_seq'), 'Monitores', 'Pantallas y monitores para PC');
INSERT INTO category (id, name, description) VALUES (nextval('category_seq'), 'Accesorios', 'Accesorios para computadoras');
INSERT INTO category (id, name, description) VALUES (nextval('category_seq'), 'Componentes', 'Componentes internos de computadoras');

-- ...existing code...

-- Suponiendo que las categorías ya fueron insertadas y sus IDs son 1 a 5

-- Productos para Laptops (category_id = 1)
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Laptop Pro 15', 'Laptop profesional de 15 pulgadas', 10, 1500.00, 1);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Laptop Air 13', 'Laptop ligera de 13 pulgadas', 20, 1200.00, 1);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Gaming Laptop X', 'Laptop para juegos de alto rendimiento', 5, 2000.00, 1);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Laptop Student', 'Laptop económica para estudiantes', 30, 700.00, 1);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Laptop Touch', 'Laptop con pantalla táctil', 8, 1300.00, 1);

-- Productos para Desktops (category_id = 51)
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Desktop Office', 'PC de escritorio para oficina', 15, 900.00, 51);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Gaming Desktop', 'PC de escritorio para juegos', 7, 1800.00, 51);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Mini PC', 'PC de escritorio compacto', 12, 600.00, 51);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'All-in-One', 'PC todo en uno', 9, 1100.00, 51);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Workstation', 'Estación de trabajo profesional', 4, 2500.00, 51);

-- Productos para Monitores (category_id = 101)
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Monitor 24"', 'Monitor LED de 24 pulgadas', 25, 200.00, 101);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Monitor 27" 4K', 'Monitor 4K UHD de 27 pulgadas', 10, 400.00, 101);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Monitor Curvo', 'Monitor curvo para gaming', 8, 350.00, 101);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Monitor UltraWide', 'Monitor ultra ancho para productividad', 6, 500.00, 101);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Monitor Touch', 'Monitor con pantalla táctil', 5, 300.00, 101);

-- Productos para Accesorios (category_id = 151)
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Mouse Inalámbrico', 'Mouse óptico inalámbrico', 50, 25.00, 151);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Teclado Mecánico', 'Teclado mecánico retroiluminado', 30, 80.00, 151);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Webcam HD', 'Cámara web HD para videollamadas', 20, 60.00, 151);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Audífonos', 'Audífonos con micrófono', 40, 45.00, 151);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Base para Laptop', 'Soporte ajustable para laptop', 35, 30.00, 151);

-- Productos para Componentes (category_id = 201)
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'SSD 1TB', 'Unidad de estado sólido de 1TB', 18, 120.00, 201);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Memoria RAM 16GB', 'Módulo de memoria DDR4 16GB', 22, 70.00, 201);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Tarjeta Gráfica', 'Tarjeta gráfica para gaming', 6, 400.00, 201);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Fuente de Poder', 'Fuente de poder 650W', 15, 90.00, 201);
INSERT INTO product (id, name, description, available_quantity, price, category_id) VALUES (nextval('product_seq'), 'Placa Madre', 'Motherboard ATX', 10, 150.00, 201);