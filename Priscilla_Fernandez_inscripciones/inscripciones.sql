-- base de datos

DROP DATABASE IF EXISTS inscripciones_db;
CREATE DATABASE inscripciones_db;
USE inscripciones_db;

-- tablas

CREATE TABLE estudiantes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    edad INT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE cursos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    duracion INT NOT NULL COMMENT 'Duración en horas'
) ENGINE=InnoDB;

-- fecha de inscripción 

CREATE TABLE inscripciones (
    id_estudiante INT NOT NULL,
    id_curso INT NOT NULL,
    fecha_inscripcion DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (id_estudiante, id_curso),
    FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id) ON DELETE CASCADE,
    FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- datos de los estudiantes y cursos

INSERT INTO estudiantes (nombre, edad) VALUES
('Juan Pérez', 20),
('María López', 22),
('Pedro Gómez', 19),
('Ana Torres', 21),
('Luis Fernández', 23);

INSERT INTO cursos (nombre, duracion) VALUES
('Matemáticas', 40),
('Física', 35),
('Historia', 25),
('Inglés', 50);

-- inscripcion a cursos

INSERT INTO inscripciones (id_estudiante, id_curso) VALUES
(1, 1), -- Juan en Matemáticas
(1, 2), -- Juan en Física
(2, 2), -- María en Física
(2, 3), -- María en Historia
(3, 1), -- Pedro en Matemáticas
(3, 4), -- Pedro en Inglés
(4, 3), -- Ana en Historia
(4, 4); -- Ana en Inglés

-- estudiantes y sus respectivos cursos

SELECT e.nombre AS estudiante, c.nombre AS curso
FROM estudiantes e
JOIN inscripciones i ON e.id = i.id_estudiante
JOIN cursos c ON c.id = i.id_curso
ORDER BY estudiante, curso;

-- estudiantes inscritos en 'Física'

SELECT e.nombre AS estudiante
FROM estudiantes e
JOIN inscripciones i ON e.id = i.id_estudiante
JOIN cursos c ON c.id = i.id_curso
WHERE c.nombre = 'Física';

-- muestra los cursos en los que esta inscrito 'María López'

SELECT c.nombre AS curso
FROM cursos c
JOIN inscripciones i ON c.id = i.id_curso
JOIN estudiantes e ON e.id = i.id_estudiante
WHERE e.nombre = 'María López';

-- estudiantes inscritos en cada curso

SELECT c.nombre AS curso, COUNT(i.id_estudiante) AS num_estudiantes
FROM cursos c
LEFT JOIN inscripciones i ON c.id = i.id_curso
GROUP BY c.id, c.nombre
ORDER BY num_estudiantes DESC, curso;

-- estudiantes que no estan inscritosen un curso

SELECT e.nombre AS estudiante
FROM estudiantes e
LEFT JOIN inscripciones i ON e.id = i.id_estudiante
WHERE i.id_estudiante IS NULL;