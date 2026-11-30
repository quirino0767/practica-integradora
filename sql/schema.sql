
DROP TABLE IF EXISTS empleados;

CREATE TABLE empleados (
    id_empleado            INTEGER PRIMARY KEY,
    nombre                 TEXT    NOT NULL,
    edad                   INTEGER NOT NULL,
    ciudad                 TEXT    NOT NULL,
    departamento           TEXT    NOT NULL,
    salario                REAL    NOT NULL,
    experiencia_anios      INTEGER NOT NULL,
    satisfaccion           REAL    NOT NULL,
    fecha_ingreso          TEXT    NOT NULL,
    genero                 TEXT    NOT NULL,
    horas_semanales        INTEGER NOT NULL,
    rango_edad             TEXT    NOT NULL,
    ratio_salario_experiencia REAL NOT NULL,
    alta_satisfaccion      INTEGER NOT NULL CHECK (alta_satisfaccion IN (0, 1)),
    antiguedad_anios       REAL    NOT NULL
);

CREATE INDEX idx_empleados_departamento ON empleados(departamento);
CREATE INDEX idx_empleados_ciudad       ON empleados(ciudad);
CREATE INDEX idx_empleados_rango_edad   ON empleados(rango_edad);
