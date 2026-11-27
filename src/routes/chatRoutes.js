
import { Router } from "express";

import {
    enviarMensaje
} from "../controllers/chatController.js";

const router = Router();

// POST /api/chat

router.post("/", enviarMensaje);

export default router;
