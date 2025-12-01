import { Router } from "express";
import { obtenerActores } from "../controllers/actoresController.js";

const router = Router();

router.get("/", obtenerActores);

export default router;
