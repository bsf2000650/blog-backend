import { Router } from "express";
import {
  signUp,
  updateUserRole,
  getAllUsers,
  updateUserAccess,
  login,
} from "../contollers/UserController.js";

const router = Router();
router.post("/sign-up", signUp);
router.post("/login", login);
router.patch("/update-user-role/:id", updateUserRole);
router.patch("/update-user-access/:id", updateUserAccess);
router.get("/get-allusers", getAllUsers);

export default router;
