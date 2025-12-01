import { Router } from "express";
import { obtenerGeneros } from "../controllers/generosController.js";

const router = Router();

router.get("/", obtenerGeneros);

export default router;
