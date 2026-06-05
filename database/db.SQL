CREATE DATABASE constructora;
USE constructora;

Create Table Herramientas
(
  idHerramienta   INT AUTO_INCREMENT PRIMARY KEY,
  nombre      VARCHAR(50) NOT NULL,
  descripcion VARCHAR(100) NOT NULL,
  fotografia  VARCHAR(200) NULL,
  Condicion   ENUM('Bueno','Regular','Malo') NOT NULL DEFAULT 'Bueno',
  Tipo        ENUM('Manual', 'Electrica') NOT NULL DEFAULT 'Electrica'
)ENGINE = INNODB;

INSERT INTO Herramientas
(Nombre, Marca, Descripcion, Tipo) VALUES
('Alicates', 'kamasa', 'Para Trabajos Electricos', 'Manual'),
('Destornillador', 'PB', 'Tipo Cruz imantado', 'Manual');

INSERT INTO Herramientas
(Nombre, Marca, Descripcion) VALUES
('Amoladora', 'Bosh', '500 Watts'),
('Taladoro', 'DeWalt', 'Inalambrico 18V');

SELECT * FROM Herramientas;