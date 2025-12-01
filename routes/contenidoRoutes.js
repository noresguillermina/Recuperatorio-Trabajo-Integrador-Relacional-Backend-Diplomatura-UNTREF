// 🎬 Contenidos y multimedia — Rutas
import { Router } from "express";
import {
    obtenerContenidos,
    obtenerPorId,
    filtrarPorQuery,
    crearContenido,
    actualizarCompleto,
    actualizarParcial,
    eliminarContenido
} from "../controllers/contenidoController.js";

const router = Router();

/**
 * @swagger
 * tags:
 *   name: Contenido
 *   description: Endpoints de gestión de contenidos (películas y series)
 */

/**
 * @swagger
 * /contenido:
 *   get:
 *     summary: Obtener todos los contenidos (con filtros opcionales)
 *     tags: [Contenido]
 *     parameters:
 *       - in: query
 *         name: titulo
 *         schema:
 *           type: string
 *         description: Filtrar por coincidencia en el título
 *       - in: query
 *         name: genero
 *         schema:
 *           type: string
 *         description: Filtrar por nombre de género
 *       - in: query
 *         name: categoria
 *         schema:
 *           type: string
 *         description: Filtrar por categoría ("Película" o "Serie")
 *     responses:
 *       200:
 *         description: Lista de contenidos obtenida correctamente
 *       500:
 *         description: Error interno del servidor
 */
router.get("/", filtrarPorQuery, obtenerContenidos);

/**
 * @swagger
 * /contenido/{id}:
 *   get:
 *     summary: Obtener un contenido por ID
 *     tags: [Contenido]
 *     parameters:
 *       - in: path
 *         name: id
 *         required: true
 *         schema:
 *           type: integer
 *         description: ID del contenido a buscar
 *     responses:
 *       200:
 *         description: Contenido encontrado
 *       404:
 *         description: Contenido no encontrado
 */
router.get("/:id", obtenerPorId);

/**
 * @swagger
 * /contenido:
 *   post:
 *     summary: Crear un nuevo contenido
 *     tags: [Contenido]
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             required:
 *               - titulo
 *               - categoria_id
 *             properties:
 *               titulo:
 *                 type: string
 *               categoria_id:
 *                 type: integer
 *               resumen:
 *                 type: string
 *               temporadas:
 *                 type: integer
 *               trailer:
 *                 type: string
 *     responses:
 *       201:
 *         description: Contenido creado con éxito
 *       400:
 *         description: Faltan campos obligatorios
 */
router.post("/", crearContenido);

/**
 * @swagger
 * /contenido/{id}:
 *   put:
 *     summary: Actualizar completamente un contenido
 *     tags: [Contenido]
 *     parameters:
 *       - in: path
 *         name: id
 *         required: true
 *         schema:
 *           type: integer
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *     responses:
 *       200:
 *         description: Contenido actualizado
 *       500:
 *         description: Error interno del servidor
 */
router.put("/:id", actualizarCompleto);

/**
 * @swagger
 * /contenido/{id}:
 *   patch:
 *     summary: Actualizar parcialmente un contenido
 *     tags: [Contenido]
 *     parameters:
 *       - in: path
 *         name: id
 *         required: true
 *         schema:
 *           type: integer
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *     responses:
 *       200:
 *         description: Contenido actualizado parcialmente
 *       500:
 *         description: Error interno del servidor
 */
router.patch("/:id", actualizarParcial);

/**
 * @swagger
 * /contenido/{id}:
 *   delete:
 *     summary: Eliminar un contenido por ID
 *     tags: [Contenido]
 *     parameters:
 *       - in: path
 *         name: id
 *         required: true
 *         schema:
 *           type: integer
 *     responses:
 *       200:
 *         description: Contenido eliminado correctamente
 *       500:
 *         description: Error interno del servidor
 */
router.delete("/:id", eliminarContenido);

export default router;

