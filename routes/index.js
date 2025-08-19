import { Router } from "express";
import UserRoutes from "./userRoutes.js";
import BlogRoutes from "./blogRoutes.js";
const router = Router();
router.use("/api/user", UserRoutes);
router.use("/api/blog/", BlogRoutes);

export default router;
