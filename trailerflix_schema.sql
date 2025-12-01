-- 🗃️ CREACIÓN DE BASE DE DATOS
CREATE DATABASE IF NOT EXISTS trailerflix;
USE trailerflix;

-- 🧩 TABLA: categorias (película / serie)
CREATE TABLE categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB COMMENT='🧩 Tipos de contenido (película o serie)';


-- 📚 TABLA: generos (fantasía, acción, etc.)
CREATE TABLE generos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB COMMENT='📚 Géneros asociados al contenido';


-- 🎭 TABLA: actores
CREATE TABLE actores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    fecha_nacimiento DATE NULL,
    nacionalidad VARCHAR(120) NULL
) ENGINE=InnoDB COMMENT='🎭 Actores y actrices del catálogo';


-- 🎬 TABLA PRINCIPAL: contenidos
CREATE TABLE contenidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    external_id VARCHAR(100) UNIQUE,      -- ID que venga del JSON original
    titulo VARCHAR(500) NOT NULL,
    resumen TEXT,
    duracion_min INT NULL,                -- Solo para películas
    año INT NULL,
    rating DECIMAL(3,1) NULL,
    director VARCHAR(255),
    categoria_id INT NOT NULL,            -- Relación con categorias

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_categoria
        FOREIGN KEY (categoria_id) REFERENCES categorias(id)
        ON DELETE RESTRICT
) ENGINE=InnoDB COMMENT='🎬 Películas y series disponibles';


-- 🎭 RELACIÓN contenido-actores (muchos a muchos)
CREATE TABLE contenido_actores (
    contenido_id INT NOT NULL,
    actor_id INT NOT NULL,
    personaje VARCHAR(255) NULL,
    orden_actuacion INT NULL,

    PRIMARY KEY (contenido_id, actor_id),

    CONSTRAINT fk_cont_act_cont
        FOREIGN KEY (contenido_id) REFERENCES contenidos(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_cont_act_actor
        FOREIGN KEY (actor_id) REFERENCES actores(id)
        ON DELETE CASCADE
) ENGINE=InnoDB COMMENT='🎭 Relación de contenidos con actores';


-- 📚 RELACIÓN contenido-generos (muchos a muchos)
CREATE TABLE contenido_generos (
    contenido_id INT NOT NULL,
    genero_id INT NOT NULL,

    PRIMARY KEY (contenido_id, genero_id),

    CONSTRAINT fk_cont_gen_cont
        FOREIGN KEY (contenido_id) REFERENCES contenidos(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_cont_gen_gen
        FOREIGN KEY (genero_id) REFERENCES generos(id)
        ON DELETE CASCADE
) ENGINE=InnoDB COMMENT='📚 Relación entre contenidos y géneros';


-- 🎞️ TABLA EXTRA: trailers
CREATE TABLE trailers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    contenido_id INT NOT NULL,
    url VARCHAR(1000),
    plataforma VARCHAR(50),

    CONSTRAINT fk_trailer_contenido
        FOREIGN KEY (contenido_id) REFERENCES contenidos(id)
        ON DELETE CASCADE
) ENGINE=InnoDB COMMENT='🎞️ Trailers asociados al contenido';


-- 📺 TABLA EXTRA: temporadas (solo series)
CREATE TABLE temporadas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    contenido_id INT NOT NULL,
    numero INT NOT NULL,
    episodios INT NOT NULL DEFAULT 0,
    descripcion TEXT,

    UNIQUE (contenido_id, numero),

    CONSTRAINT fk_temp_contenido
        FOREIGN KEY (contenido_id) REFERENCES contenidos(id)
        ON DELETE CASCADE
) ENGINE=InnoDB COMMENT='📺 Temporadas de las series';


-- ⚡ ÍNDICES PARA MEJORAR BÚSQUEDAS
CREATE INDEX idx_titulo ON contenidos(titulo);
CREATE INDEX idx_genero_nombre ON generos(nombre);
CREATE INDEX idx_actor_nombre ON actores(nombre);
