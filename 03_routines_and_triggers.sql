-- Una funcion que calcule la media entro lo que gana un empleado y los años que tiene dado su ID
DELIMITER //
CREATE OR REPLACE FUNCTION MediaSueldoEdad (trabajadorId INT) RETURNS DOUBLE
BEGIN
	DECLARE mediaSueldoEdad DOUBLE;
	SET mediaSueldoEdad = (SELECT AVG(sueldo) / edad
		FROM trabajadores
		WHERE trabajadores.trabajadorId = trabajadorId);
	RETURN mediaSueldoEdad;
END //
DELIMITER ;

SELECT MediaSueldoEdad (1);


-- Un procedimiento que elimine un aula de la bd dado su nombre
DELIMITER //
CREATE OR REPLACE PROCEDURE procDeleteAula(nombreAula VARCHAR(200))
BEGIN
	DECLARE id INT;
	SET  id = (SELECT aulaId FROM aulas WHERE nombreAula = nombre);
	DELETE FROM aulas WHERE aulaId=id;
END //
DELIMITER ;

CALL procDeleteAula('Cuarto de escobas');


-- Función que calcula la media de aforo de todas las aulas cuyo uso sea el dado
DELIMITER //
CREATE OR REPLACE FUNCTION mediaAforoUso(usoDado VARCHAR(100)) RETURNS DOUBLE
BEGIN
	DECLARE mediaAforo DOUBLE;
	SET mediaAforo = (SELECT AVG(aforoMaximo)
		FROM aulas
		WHERE aulas.uso = usoDado);
	RETURN mediaAforo;
END //
DELIMITER ;

SELECT mediaAforoUso ('Biblioteca');


-- Dado el id de una facultad devuelve el porcentaje de investigadores que también son docentes
DELIMITER //
CREATE OR REPLACE FUNCTION proporcionDocentesInvestigadores (idFacultad INT) RETURNS DOUBLE
BEGIN
	DECLARE proporcion DOUBLE;
	SET proporcion = (SELECT numeroDocentes/numeroInvestigadores *100
		FROM facultades
		WHERE facultades.facultadId = idFacultad);
	RETURN proporcion;
END //
DELIMITER ;

SELECT proporcionDocentesInvestigadores (1);


-- Procedimiento que aumente en 500 el sueldo de un trabajador dada su ID
DELIMITER //
CREATE OR REPLACE PROCEDURE procUpdateSueldo (idP INT)
BEGIN
	UPDATE trabajadores
		SET sueldo = sueldo + 500
		WHERE trabajadorId=idP;
END //
DELIMITER ;

CALL procUpdateSueldo(2);




/*
Triggers
*/

-- Trigger para fecha de jubilación incompatible con la de contratación
DELIMITER //
CREATE OR REPLACE TRIGGER RN001_triggerEdad 
BEFORE INSERT ON trabajadores
FOR EACH ROW
BEGIN
	IF (new.fEntrada > new.fSalida) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT =
		'La fecha de jubilación nunca podrá ser anterior a la de entrada';
	END IF;
END //
DELIMITER ;

INSERT INTO trabajadores (trabajadorId, dni, nombre, apellido, email, edad, sueldo, fEntrada, fSalida, esDocente, esInvestigador, facultadId, aulaId) VALUES
	(9, '00000009X', 'Persona9', 'Ejemplo9', 'worker9@example.invalid', 55, 3000, '2005-09-01', '2004-09-01', 1, 1, 7, NULL);


-- Trigger para fecha de contratación anterior a la fundación de la universidad
DELIMITER //
CREATE OR REPLACE TRIGGER RN002_triggerFecha 
BEFORE INSERT ON trabajadores
FOR EACH ROW
BEGIN
	IF (new.fEntrada < '1505-01-01') THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT =
		'No puede existir un trabajador que entrase a trabajar antes de que se fundase la universidad';
	END IF;
END //
DELIMITER ;

INSERT INTO trabajadores (trabajadorId, dni, nombre, apellido, email, edad, sueldo, fEntrada, fSalida, esDocente, esInvestigador, facultadId, aulaId) VALUES
	(9, '00000009X', 'Persona9', 'Ejemplo9', 'worker9@example.invalid', 55, 3000, '1492-09-01', '2004-09-01', 1, 1, 7, NULL);
	

-- Trigger para demasiadas facultades por zona
DELIMITER //
CREATE OR REPLACE TRIGGER RN003_triggerZona 
BEFORE INSERT ON facultades
FOR EACH ROW
BEGIN
	DECLARE numZona INT;
	SET numZona = (SELECT COUNT(*)
		FROM facultades
		WHERE zona = new.zona);
	IF (15 <= numZona) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT =
		'No puede haber más de 15 facultades en la misma zona';
	END IF;
END //
DELIMITER ;

-- Edito el numZona y lo cambio de 15 a 3 para no tener que añadir 12 lineas más antes de probar que funciona el trigger
INSERT INTO facultades (facultadId, nombreFacultad, zona, numeroDocentes, numeroInvestigadores, numeroEstudiantes, fundacion) VALUES
	(9, 'Rectoradoss', 'Reina Mercedes', 100, 120, 2000, '1950-06-02');


-- Trigger para proporcion estudiantes-docentes imposible
DELIMITER //
CREATE OR REPLACE TRIGGER RN004_triggerNumEstudiantes 
BEFORE INSERT ON facultades
FOR EACH ROW
BEGIN
	DECLARE numZona INT;
	SET numZona = (SELECT COUNT(*)
		FROM facultades
		WHERE zona = new.zona);
	IF (NEW.numeroEstudiantes/new.numeroDocentes < 5) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT =
		'La proporción de estudiantes por docentes debe ser de al menos 5 estudiantes por docente';
	END IF;
END //
DELIMITER ;	

INSERT INTO facultades (facultadId, nombreFacultad, zona, numeroDocentes, numeroInvestigadores, numeroEstudiantes, fundacion) VALUES
	(9, 'Rectoradoss', 'Reina Mercedes', 1000, 120, 2000, '1950-06-02');
	

-- Trigger fechas imposibles
DELIMITER //
CREATE OR REPLACE TRIGGER RN005_triggerReformas 
BEFORE INSERT ON aulas
FOR EACH ROW
BEGIN
	DECLARE fechaFacultad DATE;
	SET fechaFacultad = (SELECT fundacion
		FROM facultades
		WHERE facultadId = new.facultadId);
	IF (NEW.ultimaReforma < fechaFacultad) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT =
		'La última reforma no puede ser anterior a cuando se fundó esa facultad';
	END IF;
END //
DELIMITER ;	

INSERT INTO aulas (aulaId, nombre, uso, ultimaReforma, aforoMaximo, numeroPiso, estaAdaptada, facultadId) VALUES
	(9, 'Sala Becquer', 'Biblioteca', '1900-01-01', 80, 3, 1, 1);
	

-- Trigger para fecha de reforma imposible con adaptación
DELIMITER //
CREATE OR REPLACE TRIGGER RN006_triggerReformas 
BEFORE INSERT ON aulas
FOR EACH ROW
BEGIN
	IF (NEW.ultimaReforma > '2015-01-01' AND NEW.estaAdaptada = 0) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT =
		'No se puede añadir una nueva aula cuya última reforma sea posterior a 2015 pero no esté adaptada';
	END IF;
END //
DELIMITER ;	

INSERT INTO aulas (aulaId, nombre, uso, ultimaReforma, aforoMaximo, numeroPiso, estaAdaptada, facultadId) VALUES
	(10, 'Central', 'Biblioteca', '2017-01-01', 80, 3, 0, 1);