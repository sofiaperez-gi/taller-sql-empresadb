USE EmpresaDB; 

-- 1. Calcular el salario promedio de todos los empleados.
SELECT AVG(Salario) AS SalarioPromedio
FROM Empleado;

-- 2. Obtener el salario más alto y el salario más bajo de la empresa.
SELECT MAX(Salario) AS SalarioMaximo, MIN(Salario) AS SalarioMinimo
FROM Empleado; 

-- 3. Contar el número total de empleados registrados.
SELECT COUNT(*) AS TotalEmpleados
FROM Empleado;

-- 4. Calcular la suma de todos los salarios de la empresa.
SELECT SUM(Salario) AS SumaSalarios
FROM Empleado;

-- 5. Determinar la edad promedio de los empleados.
SELECT AVG(Edad) AS EdadPromedio
FROM Empleado;

-- 6. Determinar cuántos empleados tiene cada departamento.
SELECT DeptID, COUNT(*) AS CantidadEmpleados
FROM Empleado
GROUP BY DeptID;

-- 7. Calcular el salario promedio de cada departamento.
SELECT DeptID, AVG(Salario) AS SalarioPromedio
FROM Empleado
GROUP BY DeptID;

-- 8. Mostrar los departamentos cuya cantidad de empleados sea superior a 3.
SELECT DeptID, COUNT(*) AS CantidadEmpleados
FROM Empleado
GROUP BY DeptID
HAVING COUNT(*) > 3;

-- 9. Mostrar los departamentos cuyo salario promedio sea superior a $4.000.000.
SELECT DeptID, AVG(Salario) AS SalarioPromedio
FROM Empleado
GROUP BY DeptID
HAVING AVG(Salario) > 4000000;

-- 10. Identificar el salario máximo registrado en cada departamento.
SELECT DeptID, MAX(Salario) AS SalarioMaximo
FROM Empleado
GROUP BY DeptID;

-- 11. Mostrar el nombre y apellido de cada empleado junto con el nombre de su departamento.
SELECT e.Nombre, e.Apellido, d.NombreDepto
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID;

-- 12. Consultar los empleados que pertenecen al departamento de Tecnología.
SELECT e.EmpID, e.Nombre, e.Apellido, e.Edad, e.Salario, d.NombreDepto
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.NombreDepto = 'Tecnologia';

-- 13. Mostrar el nombre de cada departamento y la cantidad de empleados asociados.
SELECT d.NombreDepto, COUNT(e.EmpID) AS CantidadEmpleados
FROM Departamento d
LEFT JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto;

-- 14. Consultar los empleados que trabajan en departamentos ubicados en el edificio principal.
SELECT e.EmpID, e.Nombre, e.Apellido, d.NombreDepto, d.Ubicacion
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.Ubicacion LIKE '%Edificio principal%';

-- 15. Mostrar el nombre del departamento, el nombre completo del empleado y su salario, ordenando los resultados por departamento y salario de mayor a menor.
SELECT d.NombreDepto, CONCAT(e.Nombre, ' ', e.Apellido) AS NombreCompleto, e.Salario
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
ORDER BY d.NombreDepto ASC, e.Salario DESC;

-- 16. Consultar los empleados que tienen un salario superior al salario promedio de la empresa.
SELECT EmpID, Nombre, Apellido, Salario
FROM Empleado
WHERE Salario > (
    SELECT AVG(Salario)
    FROM Empleado
);

-- 17. Identificar los empleados que reciben el salario más alto de toda la empresa.
SELECT EmpID, Nombre, Apellido, Salario
FROM Empleado
WHERE Salario = (
    SELECT MAX(Salario)
    FROM Empleado
);

-- 18. Consultar los empleados cuyo salario sea superior al salario promedio de su respectivo departamento.
SELECT e.EmpID, e.Nombre, e.Apellido, e.DeptID, e.Salario
FROM Empleado e
WHERE e.Salario > (
    SELECT AVG(e2.Salario)
    FROM Empleado e2
    WHERE e2.DeptID = e.DeptID
);

-- 19. Identificar el departamento que tiene el mayor número de empleados.
SELECT d.DeptID, d.NombreDepto, COUNT(e.EmpID) AS CantidadEmpleados
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING COUNT(e.EmpID) = (
    SELECT MAX(Conteo)
    FROM (
        SELECT COUNT(*) AS Conteo
        FROM Empleado
        GROUP BY DeptID
    ) AS SubConteo
);