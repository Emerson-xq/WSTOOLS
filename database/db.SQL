CREATE DATABASE constructora;
USE constructora;

Create Table herramientas
(
  idHerramienta   INT AUTO_INCREMENT PRIMARY KEY,
  nombre      VARCHAR(50) NOT NULL,
  marca       VARCHAR(50) NOT NULL,
  descripcion VARCHAR(100) NOT NULL,
  fotografia  VARCHAR(200) NULL,
  Condicion   ENUM('Bueno','Regular','Malo') NOT NULL DEFAULT 'Bueno',
  Tipo        ENUM('Manual', 'Electrica') NOT NULL DEFAULT 'Electrica'
)ENGINE = INNODB;

INSERT INTO Herramientas
(nombre, marca, descripcion, tipo) VALUES
('Alicates', 'kamasa', 'Para Trabajos Electricos', 'Manual'),
('Destornillador', 'PB', 'Tipo Cruz imantado', 'Manual');

INSERT INTO Herramientas
(nombre, marca, descripcion) VALUES
('Amoladora', 'Bosh', '500 Watts'),
('Taladoro', 'DeWalt', 'Inalambrico 18V');

SELECT * FROM Herramientas;
DROP TABLE Herramientas;