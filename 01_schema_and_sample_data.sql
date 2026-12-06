-- Portfolio edition: worker records and identifying room name replaced with synthetic examples.
DROP TABLE IF EXISTS trabajadores;
DROP TABLE IF EXISTS aulas;
DROP TABLE IF EXISTS facultades;


CREATE TABLE facultades (
	facultadId INT NOT NULL AUTO_INCREMENT,
	nombreFacultad VARCHAR(300) NOT NULL UNIQUE,
	zona VARCHAR(200) NOT NULL,
	numeroDocentes INT NOT NULL,
	numeroInvestigadores INT NOT NULL,
	numeroEstudiantes INT NOT NULL,
	fundacion DATE,
	PRIMARY KEY (facultadId),
	CONSTRAINT invalidNumeroDocentes CHECK (numeroInvestigadores >= numeroDocentes),
	CONSTRAINT invalidNumeroEstudiantes CHECK (numeroEstudiantes > numeroDocentes)
	);


CREATE TABLE aulas (
	aulaId INT NOT NULL AUTO_INCREMENT,
	nombre VARCHAR(200) NOT NULL,
	uso VARCHAR(100),
	ultimaReforma DATE,
	aforoMaximo INT,
	numeroPiso INT,
	estaAdaptada BOOLEAN NOT NULL,
	facultadId INT NOT NULL,
	PRIMARY KEY (aulaId),
	FOREIGN KEY (facultadId) REFERENCES facultades (facultadId),
	CONSTRAINT invalidUso CHECK (uso IN 
		('Biblioteca', 'Laboratorio', 'Clase', 'Despacho', 'Mantenimiento', 'Comedor', 'Baño', 'Reuniones'))
	);
	
CREATE TABLE trabajadores (
	trabajadorId INT NOT NULL AUTO_INCREMENT,
	dni CHAR(9) NOT NULL UNIQUE,
	nombre VARCHAR(100) NOT NULL,
	apellido VARCHAR(100) NOT NULL,
	email VARCHAR(200) UNIQUE,
	edad INT NOT NULL,
	sueldo INT NOT NULL,
	fEntrada DATE NOT NULL,
	fSalida DATE,
	esDocente BOOLEAN NOT NULL,
	esInvestigador BOOLEAN NOT NULL,
	facultadId INT NOT NULL,
	aulaId INT DEFAULT (NULL),
	PRIMARY KEY (trabajadorId),
	FOREIGN KEY (facultadId) REFERENCES facultades (facultadId),
	FOREIGN KEY (aulaId) REFERENCES aulas (aulaId),
	CONSTRAINT invalidDespacho CHECK ((esDocente=0 AND aulaId IS NULL) OR (esDocente=1 AND aulaId != NULL) OR (esDocente=1 AND aulaId IS NULL)),
	CONSTRAINT docenteSiempreEsInvestigador CHECK (esDocente <= esInvestigador),
	CONSTRAINT invalidadEdad CHECK (edad >= 18)
	);
	
	
-- Inserción de datos
INSERT INTO facultades (facultadId, nombreFacultad, zona, numeroDocentes, numeroInvestigadores, numeroEstudiantes, fundacion) VALUES
	(1, 'Rectorado', 'Prado San Sebastian', 100, 120, 2000, '1950-06-02'),
	(2, 'Facultad de Derecho', 'San Bernardo', 50, 70, 1000, '2010-05-02'),
	(3, 'ETSII', 'Reina Mercedes', 60, 60, 800, '1970-07-12'),
	(4, 'ETSI', 'La Cartuja', 90, 130, 1300, '1999-11-1'),
	(5, 'Facultad de Farmacia', 'Reina Mercedes', 55, 65, 600, '1980-12-25'),
	(6, 'Facultad de Ciencias de la Educación', 'San Bernardo', 40, 45, 860, '2001-09-11'),
	(7, 'Facultad de Matemáticas', 'Reina Mercedes', 95, 115, 1100, '1960-08-01'),
	(8, 'Facultad de Bellas Artes', 'La Campana', 40, 50, 400, '1950-06-10');

INSERT INTO aulas (aulaId, nombre, uso, ultimaReforma, aforoMaximo, numeroPiso, estaAdaptada, facultadId) VALUES
	(1, 'Sala de Manuales', 'Biblioteca', '2005-01-01', 80, 3, 1, 1),
	(2, 'Bunker de Mates', 'Biblioteca', '1970-08-01', 200, -1, 0, 7),
	(3, 'F1.30', 'Clase', '2010-01-01', 30, 1, 0, 3),
	(4, 'Aula Magna', 'Reuniones', '1955-07-01', 200, 0, 0, 1),
	(5, 'Despacho de ejemplo', 'Despacho', '2015-12-24', 2, 3, 1, 4),
	(6, 'G1.35', 'Laboratorio', '2012-02-10', 20, 1, 1, 3),
	(7, 'Cuarto de escobas', 'Mantenimiento', '2004-10-10', 2, 1, 0, 6),
	(8, 'Comedor Matemáticas', 'Comedor', '2020-05-10', 100, 0, 1, 7);
	
INSERT INTO trabajadores (trabajadorId, dni, nombre, apellido, email, edad, sueldo, fEntrada, fSalida, esDocente, esInvestigador, facultadId, aulaId) VALUES
    (1, '00000001X', 'Persona1', 'Ejemplo1', 'worker1@example.invalid', 29, 1800, '2010-01-01', NULL, 1, 1, 7, NULL),
    (2, '00000002X', 'Persona2', 'Ejemplo2', 'worker2@example.invalid', 33, 2000, '2010-01-01', NULL, 0, 1, 6, NULL),
    (3, '00000003X', 'Persona3', 'Ejemplo3', 'worker3@example.invalid', 37, 2200, '2010-01-01', NULL, 1, 1, 2, NULL),
    (4, '00000004X', 'Persona4', 'Ejemplo4', NULL, 41, 2400, '2010-01-01', NULL, 1, 1, 8, NULL),
    (5, '00000005X', 'Persona5', 'Ejemplo5', 'worker5@example.invalid', 45, 2600, '2010-01-01', NULL, 1, 1, 3, NULL),
    (6, '00000006X', 'Persona6', 'Ejemplo6', 'worker6@example.invalid', 49, 2800, '2010-01-01', NULL, 1, 1, 4, 5),
    (7, '00000007X', 'Persona7', 'Ejemplo7', 'worker7@example.invalid', 53, 3000, '2010-01-01', NULL, 1, 1, 1, NULL),
    (8, '00000008X', 'Persona8', 'Ejemplo8', 'worker8@example.invalid', 57, 3200, '2010-01-01', '2023-06-28', 1, 1, 3, NULL);
