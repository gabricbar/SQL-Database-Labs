/* 
	5/5 JOIN
	5/5  GROUP BY
	3/3 HAVING
	6/2 ORDER BY
	1/1 LIMIT y OFFSET
	2/1 LIKE
*/


-- Nombre y apellidos del trajador y el nombre de la facultad en la que trabajae
SELECT nombre, apellido, facultades.nombreFacultad
	FROM trabajadores
	NATURAL JOIN facultades;

-- Media de aforo de todas las aulas de una misma facultad y su nombre ordenadas por Id de la facultad y que tengan un aforo medio mayor a 20
SELECT facultades.nombreFacultad, AVG(aforoMaximo) AS aforoMedio
	FROM aulas
	JOIN facultades ON (aulas.facultadId = facultades.facultadId)
	GROUP BY (facultades.nombreFacultad) HAVING (aforoMedio > 20)
	ORDER BY facultades.facultadId;
	
-- Los 3 apellidos y la zona de su facultad de trabajadores con mayor sueldo ordenados alfabeticamente, saltado los 2 primeros
SELECT apellido, facultades.zona
	FROM trabajadores
	JOIN facultades ON (trabajadores.facultadId = facultades.facultadId)
	ORDER BY sueldo
	LIMIT 3 OFFSET 2;
	
-- Media de estudiantes por zona ordenadas de mayor a menor
SELECT zona, AVG(numeroEstudiantes)
	FROM facultades
	GROUP BY zona
	ORDER BY AVG(numeroEstudiantes) DESC;

-- Mayor sueldo por facultades ordenados de forma inversa
SELECT nombreFacultad, MAX(trabajadores.sueldo) AS maxSueldo
	FROM facultades
	JOIN trabajadores ON (facultades.facultadId = trabajadores.facultadId)
	GROUP BY nombreFacultad
	ORDER BY maxSueldo;

-- Edad media de los trabajadores por facultad ordenada de forma descendente, solo mostrando aquellas cuyo nombre empiesza por "Facultad"
SELECT nombreFacultad, avg(trabajadores.edad) AS edadMedia
	FROM facultades
	JOIN trabajadores ON (facultades.facultadId = trabajadores.facultadId)
	GROUP BY nombreFacultad HAVING (nombreFacultad LIKE 'Facultad%')
	ORDER BY edadMedia DESC;
	
-- El número de trabajadores cuyo dni empieza por 5
SELECT COUNT(*)
	FROM trabajadores
	WHERE dni LIKE '5%';
	
-- Media de aforo por uso ordenadas de mayor a menor solo mostrando las mayores a 25
SELECT uso, AVG(aforoMaximo) AS aforoPromedio
	FROM aulas
	GROUP BY uso HAVING (aforoPromedio > 25)
	ORDER BY aforoPromedio desc;

-- La edad del trabajador más mayor
SELECT MAX(edad)
	FROM trabajadores;
	
-- La lista de nombres y apellidos de investigadores que no son docentes
SELECT nombre, apellido
	FROM trabajadores
	WHERE esDocente=0 AND esInvestigador=1;