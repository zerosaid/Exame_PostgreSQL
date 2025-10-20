CREATE TABLE clientes (
    cliente_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    tel VARCHAR(30),
    direccion TEXT,
    ciudad VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);


CREATE TABLE sucursales (
    sucursales_id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    direccion TEXT,
    ciudad VARCHAR(100),
    telefon VARCHAR(30),
    UNIQUE(nombre, ciudad)
);

CREATE TABLE generos (
    generos_id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL
);


CREATE TABLE peliculas (
    peliculas_id SERIAL PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    director VARCHAR(200),
    ano_de_lanzamiento INT CHECK (ano_de_lanzamiento > 1890 AND ano_de_lanzamiento <= extract(year from now())::int),
    precio_renta NUMERIC(8,2) NOT NULL CHECK (precio_renta >= 0),
    duracion_minutos INT CHECK (duracion_minutos > 0),
    descripcion TEXT,
    generos_id INT REFERENCES generos(generos_id) ON DELETE SET NULL
);

CREATE TABLE inventario (
    inventario_id SERIAL PRIMARY KEY,
    sucursales_id INT NOT NULL REFERENCES sucursales(sucursales_id) ON DELETE CASCADE,
    peliculas_id INT NOT NULL REFERENCES peliculas(peliculas_id) ON DELETE CASCADE,
    copias_totales INT NOT NULL CHECK (copias_totales >= 0),
    copias_en_renta INT NOT NULL CHECK (copias_en_renta >= 0 AND copias_en_renta <= copias_totales),
    UNIQUE(sucursales_id, peliculas_id)
);

CREATE TABLE rentas (
    rentas_id SERIAL PRIMARY KEY,
    cliente_id INT NOT NULL REFERENCES clientes(cliente_id) ON DELETE CASCADE,
    inventario_id INT NOT NULL REFERENCES inventario(inventario_id) ON DELETE RESTRICT,
    fecha_de_renta TIMESTAMP WITH TIME ZONE DEFAULT now() NOT NULL,
    hora_entrega DATE NOT NULL,
    fecha_de_devolucion DATE,
    costo NUMERIC(10,2) NOT NULL CHECK (costo >= 0)
);

CREATE TABLE pagos (
    pago_id SERIAL PRIMARY KEY,
    cliente_id INT NOT NULL REFERENCES clientes(cliente_id) ON DELETE CASCADE,
    fecha_pago TIMESTAMP WITH TIME ZONE DEFAULT now() NOT NULL,
    monto NUMERIC(10,2) NOT NULL CHECK (monto > 0),
    metod VARCHAR(50),
    nota_del_cliente TEXT
);
