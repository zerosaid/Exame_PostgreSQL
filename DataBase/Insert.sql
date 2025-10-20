
-- Inserciones, 
-- porque? 
-- Nomas we, tu inserta eso y ya

-- Categorias
insert into generos (name) values
('Acción'),('Comedia'),('Drama'),('Terror'),('Ciencia Ficción'),
('Animación'),('Documental'),('Romance');

select * from generos;

-- Sucursales
insert into sucursales (nombre, direccion, ciudad, telefon) values
('Centro', 'Calle 1 #10-20', 'Bogotá', '601-1111111'),
('Norte', 'Calle 50 #20-10', 'Bogotá', '601-2222222'),
('Mall Norte', 'Av 15 #30-50', 'Medellín', '604-3333333'),
('Plaza Central', 'Calle Real 45', 'Cali', '602-4444444'),
('Puerto', 'Av Mar 100', 'Cartagena', '605-5555555'),
('XXXNetflix', 'Calle 13 #11-19', 'Bucaramanga', '606-6666666'),
('Solara', 'Av JR #9-45', 'Valledupar', '607-7777777');

select * from sucursales;

-- peliculas
insert into peliculas(titulo , director, ano_de_lanzamiento , precio_renta , duracion_minutos , descripcion , generos_id) values
('Rápido y Furioso', 'Justin Lin', 2009, 3.50, 120, 'Acción urbana', 1),
('La Gran Risa', 'Ana Pérez', 2015, 2.50, 95, 'Comedia familiar', 2),
('Cielo Rojo', 'Carlos Duarte', 2022, 4.00, 110, 'Drama contemporáneo', 3),
('La Casa Oscura', 'Marta Ruiz', 2020, 3.00, 100, 'Terror psicológico', 4),
('Mundo Futuro', 'J. K. Stone', 2024, 4.50, 130, 'Aventura sci-fi', 5),
('Pequeños Héroes', 'L. Gómez', 2018, 2.75, 85, 'Animación infantil', 6),
('Planeta Verde', 'N. Alvarez', 2019, 3.20, 90, 'Documental medio ambiente', 7),
('Amor en Septiembre', 'R. Torres', 2021, 3.80, 105, 'Romance moderno', 8),
('Fuga Final', 'S. Ortega', 2017, 3.10, 115, 'Acción y suspense', 1),
('Comedia Nupcial', 'V. Medina', 2016, 2.40, 92, 'Comedia romántica', 2),
('Ecos del Tiempo', 'P. Morales', 2020, 3.90, 125, 'Drama histórico', 3),
('La Noche Larga', 'I. Benitez', 2023, 4.20, 98, 'Terror sobrenatural', 4),
('Horizonte Azul', 'E. Ríos', 2022, 3.60, 117, 'Ciencia ficción dramática', 5),
('Animales del Bosque', 'F. Castillo', 2014, 2.00, 60, 'Animación documental', 6),
('Documentos Ocultos', 'G. Salas', 2013, 2.50, 75, 'Documental investigativo', 7),
('Jhon Wick', 'G.C. Stagelkin', 2011, 4.50, 96, 'Heroe de Accion', 1);

select * from peliculas;

-- Clientes
INSERT INTO clientes(nombre, apellido, email, tel, direccion, ciudad) values
('Andrés','Martínez','andres.m@example.com','3001112222','Cll 10 #5-20','Bogotá'),
('María','Lopez','maria.l@example.com','3002223333','Cll 8 #7-10','Bogotá'),
('Juan','Gómez','juan.g@gmail.com','3013334444','Carr 2 #12','Medellín'),
('Lucía','Vargas','lucia.v@hotmail.com','3024445555','Av 9 #23-11','Cali'),
('Carlos','Ramírez','carlos.r@hotmail.com','3035556666','Cll 15 #30','Cartagena'),
('Sofía','Pacheco','sofia.p@gmail.com','3046667777','Cll 44 #10','Bogotá'),
('Diego','Herrera','diego.h@gmail.com','3057778888','Cra 7 #89','Medellín'),
('Angela','Suarez','angela.s@example.com','3068889999','Cll 2 #3','Cali'),
('Pablo','Cruz','pablo.c@example.com','3079990000','Av 1 #1','Cartagena'),
('Valentina','Ortega','valentina.o@hotmail.com','3080001111','Cll 33 #21','Bogotá');

select * from clientes;

-- inventario
INSERT INTO inventario(sucursales_id, peliculas_id, copias_totales, copias_en_renta) VALUES
(1,1,5,3),(1,2,3,2),(1,3,2,2),(1,4,4,1),
(2,5,3,3),(2,6,6,6),(2,7,2,1),
(3,8,3,2),(3,9,2,1),(3,10,4,4),
(4,11,2,2),(4,12,3,3),(4,13,2,2),
(5,14,5,4),(5,15,3,3), (6,16,69,15);

select * from inventario;

-- rentas
insert into rentas(cliente_id, inventario_id, fecha_de_renta, hora_entrega, fecha_de_devolucion, costo) VALUES
(1,1,'2025-09-01 10:00:00+00','2025-09-05','2025-09-04', 14.00),
(2,2,'2025-09-03 12:00:00+00','2025-09-06','2025-09-06', 7.50),
(3,5,'2025-08-20 09:00:00+00','2025-08-25','2025-08-24', 13.50),
(4,8,'2025-10-01 14:00:00+00','2025-10-05', null, 15.40),
(5,9,'2025-09-15 18:00:00+00','2025-09-18','2025-09-18', 6.20),
(6,6,'2025-10-05 11:00:00+00','2025-10-07', null, 5.50),
(7,3,'2025-09-10 16:00:00+00','2025-09-14','2025-09-13', 12.00),
(8,4,'2025-09-20 13:00:00+00','2025-09-23','2025-09-23', 9.00),
(9,14,'2025-10-02 10:30:00+00','2025-10-06', null, 8.00),
(10,11,'2025-09-29 15:00:00+00','2025-10-03','2025-10-02', 7.80),
(6,16,'2025-11-19 08:30:00+00', '2025-12-10', null, 19.00);

-- pagos
insert into pagos (cliente_id , fecha_pago , monto , metod, nota_del_cliente) values
(1,'2025-09-04 11:00:00+00',14.00,'Tarjeta','Pago alquiler Rápido y Furioso'),
(2,'2025-09-06 12:30:00+00',7.50,'Efectivo','Pago La Gran Risa'),
(3,'2025-08-24 10:00:00+00',13.50,'Tarjeta','Pago Mundo Futuro'),
(4,'2025-10-02 09:00:00+00',15.40,'Transferencia','Pago Fuga Final'),
(5,'2025-09-18 19:00:00+00',6.20,'Efectivo','Pago Fuga Final'),
(6,'2025-10-06 12:00:00+00',5.50,'Tarjeta','Pago Pequeños Héroes'),
(7,'2025-09-13 17:00:00+00',12.00,'Efectivo','Pago Cielo Rojo'),
(8,'2025-09-23 14:00:00+00',9.00,'Tarjeta','Pago La Casa Oscura'),
(9,'2025-10-03 11:00:00+00',8.00,'Efectivo','Pago Animales del Bosque'),
(10,'2025-10-02 16:00:00+00',7.80,'Tarjeta','Pago Ecos del Tiempo'),
(6,'2025-12-10 17:00:00+00',19.00,'Efectivo', 'Pago Jhon Wick');
