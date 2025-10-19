CREATE SCHEMA IF NOT EXISTS videoclub;
SET search_path TO videoclub;

-- ======================
-- TABLAS PRINCIPALES
-- ======================

CREATE TABLE socio (
    id SERIAL PRIMARY KEY,
    numero_socio INT NOT NULL,
    dni VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    telefono VARCHAR(15) NOT NULL
);

CREATE TABLE direccion (
    id SERIAL PRIMARY KEY,
    socio_id INT NOT NULL,
    codigo_postal VARCHAR(5),
    calle VARCHAR(100),
    numero INT,
    piso VARCHAR(10),
    CONSTRAINT fk_direccion_socio
        FOREIGN KEY (socio_id)
        REFERENCES socio(id)
        ON DELETE CASCADE
);

CREATE TABLE pelicula (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    sinopsis VARCHAR(500) NOT NULL
);

CREATE TABLE director (
    id SERIAL PRIMARY KEY,
    nombre_completo VARCHAR(100) NOT NULL
);

CREATE TABLE genero (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE copia (
    id SERIAL PRIMARY KEY,
    pelicula_id INT NOT NULL,
    codigo_interno VARCHAR(10) NOT NULL,
    condicion VARCHAR(100) NOT NULL,
    CONSTRAINT fk_copia_pelicula
        FOREIGN KEY (pelicula_id)
        REFERENCES pelicula(id)
        ON DELETE CASCADE
);

CREATE TABLE prestamo (
    id SERIAL PRIMARY KEY,
    copia_id INT NOT NULL,
    socio_id INT NOT NULL,
    fecha_prestamo DATE NOT NULL,
    fecha_devolucion DATE,
    observaciones VARCHAR(200),
    CONSTRAINT fk_prestamo_copia
        FOREIGN KEY (copia_id)
        REFERENCES copia(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_prestamo_socio
        FOREIGN KEY (socio_id)
        REFERENCES socio(id)
        ON DELETE CASCADE
);

CREATE TABLE pelicula_director (
    pelicula_id INT NOT NULL,
    director_id INT NOT NULL,
    PRIMARY KEY (pelicula_id, director_id),
    CONSTRAINT fk_pelicula_director_pelicula
        FOREIGN KEY (pelicula_id)
        REFERENCES pelicula(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_pelicula_director_director
        FOREIGN KEY (director_id)
        REFERENCES director(id)
        ON DELETE CASCADE
);

CREATE TABLE pelicula_genero (
    pelicula_id INT NOT NULL,
    genero_id INT NOT NULL,
    PRIMARY KEY (pelicula_id, genero_id),
    CONSTRAINT fk_pelicula_genero_pelicula
        FOREIGN KEY (pelicula_id)
        REFERENCES pelicula(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_pelicula_genero_genero
        FOREIGN KEY (genero_id)
        REFERENCES genero(id)
        ON DELETE CASCADE
);

-- ===================
-- DATOS DE PRUEBA
-- ===================


INSERT INTO socio (numero_socio, dni, nombre, apellidos, fecha_nacimiento, telefono) VALUES
(1001, '12345678A', 'Lucas', 'Prieto Almeida', '2001-02-10', '600111222'),
(1002, '87654321B', 'María', 'García Pérez', '1990-06-05', '600333444'),
(1003, '11223344C', 'Carlos', 'López Sánchez', '1985-09-12', '600555666'),
(1004, '99887766D', 'Ana', 'Fernández Castro', '1995-03-15', '600777888'),
(1005, '55667788E', 'David', 'Martínez Gómez', '1992-12-01', '600999000'),
(1006, '44556677F', 'Laura', 'Vázquez Iglesias', '1988-07-21', '601111222'),
(1007, '33445566G', 'Pablo', 'Suárez Torres', '1983-10-17', '601333444'),
(1008, '22334455H', 'Elena', 'Domínguez López', '1999-01-09', '601555666'),
(1009, '99887755J', 'Raúl', 'Castro Rey', '1979-06-25', '601777888'),
(1010, '88776655K', 'Sofía', 'Pérez Muñoz', '1996-04-30', '601999000');


INSERT INTO direccion (socio_id, codigo_postal, calle, numero, piso) VALUES
(1, '15001', 'Calle Real', 10, '2A'),
(2, '15002', 'Avenida Finisterre', 120, '5B'),
(3, '15003', 'Rúa Nueva', 33, '3º'),
(4, '15004', 'Paseo de Ronda', 85, '1ºC'),
(5, '15005', 'Rúa San Andrés', 50, NULL),
(6, '15006', 'Calle Barcelona', 22, '4A'),
(7, '15007', 'Rúa Juana de Vega', 45, '1º'),
(8, '15008', 'Calle Santiago', 99, NULL),
(9, '15009', 'Avenida del Puerto', 7, '3ºB'),
(10, '15010', 'Rúa Orzán', 18, '2B');


INSERT INTO pelicula (titulo, sinopsis) VALUES
('Origen', 'Un ladrón roba secretos entrando en los sueños.'),
('El Gran Hotel Budapest', 'Un conserje legendario y su aprendiz.'),
('Interstellar', 'Exploradores viajan más allá de la galaxia.'),
('La La Land', 'Dos artistas persiguen sus sueños en Los Ángeles.'),
('Pulp Fiction', 'Historias entrelazadas del crimen en Los Ángeles.'),
('Gladiator', 'Un general romano busca venganza como gladiador.'),
('Matrix', 'Un hacker descubre la verdad sobre su realidad.'),
('Avatar', 'Un soldado se une a los Na’vi en Pandora.'),
('El Padrino', 'La historia de la familia mafiosa Corleone.'),
('Titanic', 'Romance a bordo del famoso barco hundido.'),
('Forrest Gump', 'La vida de un hombre con una historia extraordinaria.'),
('Toy Story', 'Los juguetes cobran vida cuando los humanos no miran.');


INSERT INTO director (nombre_completo) VALUES
('Christopher Nolan'),
('Wes Anderson'),
('Damien Chazelle'),
('Quentin Tarantino'),
('Ridley Scott'),
('Lana Wachowski'),
('James Cameron'),
('Francis Ford Coppola'),
('Robert Zemeckis'),
('John Lasseter'),
('Steven Spielberg'),
('Martin Scorsese');


INSERT INTO genero (nombre) VALUES
('Ciencia Ficción'),
('Comedia'),
('Drama'),
('Acción'),
('Musical'),
('Animación'),
('Romance');


INSERT INTO pelicula_director (pelicula_id, director_id) VALUES
(1,1),(2,2),(3,1),(4,3),(5,4),(6,5),(7,6),(8,7),(9,8),(10,7),(11,9),(12,10);


INSERT INTO pelicula_genero (pelicula_id, genero_id) VALUES
(1,1),(2,2),(3,1),(4,5),(5,4),(6,4),(7,1),(8,1),(9,3),(10,7),(11,3),(12,6);


INSERT INTO copia (pelicula_id, codigo_interno, condicion) VALUES
(1,'A001','Buena'),(1,'A002','Excelente'),(1,'A003','Rayada'),
(2,'B001','Buena'),(2,'B002','Excelente'),
(3,'C001','Excelente'),(3,'C002','Buena'),
(4,'D001','Buena'),(4,'D002','Excelente'),
(5,'E001','Usada'),
(6,'F001','Excelente'),(6,'F002','Buena'),
(7,'G001','Buena'),(7,'G002','Buena'),
(8,'H001','Excelente'),(8,'H002','Rayada'),
(9,'I001','Buena'),(9,'I002','Excelente'),
(10,'J001','Excelente'),
(11,'K001','Buena'),(11,'K002','Usada'),
(12,'L001','Excelente'),(12,'L002','Buena');

INSERT INTO prestamo (copia_id, socio_id, fecha_prestamo, fecha_devolucion, observaciones) VALUES
(1,2,'2025-10-10',NULL,'Película aún prestada'),
(2,3,'2025-09-01','2025-09-05','Devuelta en buen estado'),
(3,4,'2025-10-01',NULL,'Pendiente de devolución'),
(4,1,'2025-08-15','2025-08-20','Sin incidencias'),
(5,5,'2025-10-02',NULL,'Cliente habitual'),
(6,6,'2025-09-28','2025-10-02','Devuelta correctamente'),
(7,7,'2025-09-20',NULL,'Cliente reportó defecto en copia'),
(8,8,'2025-09-12','2025-09-20','Devuelta sin caja'),
(9,9,'2025-10-03',NULL,'Aún prestada'),
(10,10,'2025-09-10','2025-09-15','Devuelta a tiempo'),
(11,1,'2025-10-01',NULL,'Prestada recientemente'),
(12,2,'2025-10-05','2025-10-12','Devuelta sin incidencias'),
(13,3,'2025-09-15','2025-09-25','Buena condición'),
(14,4,'2025-10-04',NULL,'Pendiente devolución'),
(15,5,'2025-10-09',NULL,'Devuelta rayada'),
(16,6,'2025-10-07','2025-10-13','Correcta'),
(17,7,'2025-09-29','2025-10-05','Retraso leve'),
(18,8,'2025-10-02',NULL,'Cliente pidió extensión'),
(19,9,'2025-07-03','2025-07-10','Devuelta sin caja'),
(20,10,'2025-07-05','2025-07-12','Buena condición'),
(21,1,'2025-07-08','2025-07-16','Sin incidencias'),
(22,2,'2025-07-10','2025-07-15','Devuelta rayada'),
(23,3,'2025-07-12',NULL,'Pendiente devolución');

-- ======================================
-- CONSULTA FINAL: Películas disponibles
-- ======================================

SELECT
    p.titulo,
    COUNT(c.id) FILTER (
        WHERE NOT EXISTS (
            SELECT 1
            FROM prestamo pr
            WHERE pr.copia_id = c.id
              AND pr.fecha_devolucion IS NULL
        )
    ) AS copias_disponibles,
    COUNT(c.id) AS copias_totales
FROM pelicula p
LEFT JOIN copia c ON c.pelicula_id = p.id
GROUP BY p.titulo
ORDER BY p.titulo;


