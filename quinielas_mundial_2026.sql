
--1) Entidad: Usuario
CREATE TABLE Usuario (
    id_usuario      INTEGER        PRIMARY KEY UNIQUE,
    Username        VARCHAR(50)    UNIQUE,
    nombre          VARCHAR(50),
    pass            VARCHAR(50),
    fecha_registro  TIMESTAMP       DEFAULT CURRENT_TIMESTAMP
);

-- 2) Entidad: Grupo
CREATE TABLE Grupo (
    id_grupo        VARCHAR(50)     PRIMARY KEY,
    nombre_grupo    VARCHAR(50)     UNIQUE
);

-- 3) Entidad: Fase
CREATE TABLE Fase (
    id_fase         VARCHAR(50)     PRIMARY KEY,
    nombre_fase     VARCHAR(50) UNIQUE,
    orden           INTEGER
);

-- 4) Entidad: Equipo
CREATE TABLE Equipo (
    id_equipo           VARCHAR(50)          PRIMARY KEY,
    nombre              VARCHAR(50),
    pais                VARCHAR(50),
    bandera             BYTEA, --podemos almacenar la imagen de la bandera como un arreglo de bytes o una URL que apunte a la imagen en un bucket                             
    puntos_obtenidos    INTEGER,
    goles_dif           INTEGER,
    id_grupo            INTEGER ,
    FOREIGN KEY (id_grupo) REFERENCES Grupo(id_grupo)
);

-- 5) Entidad: Partido
CREATE TABLE Partido (
    id_partido          VARCHAR(50)     PRIMARY KEY,
    fecha               DATE,
    hora                TIME,
    estado              VARCHAR(50),
    goles_equipo1       INTEGER,
    goles_equipo2       INTEGER,
    id_fase             INTEGER,
    id_equipo1          INTEGER,           
    id_equipo2          INTEGER,           
    FOREIGN KEY (id_fase) REFERENCES Fase(id_fase),
    FOREIGN KEY (id_equipo1) REFERENCES Equipo(id_equipo),
    FOREIGN KEY (id_equipo2) REFERENCES Equipo(id_equipo)
);

-- 6) Entidad: Quiniela
CREATE TABLE Quiniela (
    id_quiniela             VARCHAR(50)        PRIMARY KEY,
    prediccion_marcador     VARCHAR(50)     NOT NULL,
    prediccion_puntaje      VARCHAR(50)     NOT NULL,
    puntos_obtenidos        INTEGER         NOT NULL DEFAULT 0,
    id_usuario              INTEGER         NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
);

-- 7) Relacion: Resultado
CREATE TABLE Resultado (
    id_quiniela     VARCHAR(50),
    id_partido      VARCHAR(50),
    PRIMARY Key (id_quiniela, id_partido),
    FOREIGN KEY (id_quiniela) REFERENCES Quiniela(id_quiniela),
    FOREIGN KEY (id_partido) REFERENCES Partido(id_partido)
);
