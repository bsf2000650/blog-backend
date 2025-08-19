import { Router } from "express";
import {
  createBlog,
  deleteBlog,
  userGetAllBlogs,
  getAllBlogs,
  subscribeBlog,
  likeBlog,
  getLikes,
  createComment,
  unsubscribeBlog,
  getBlogComment,
  createReply,
  updateBlogStatus,
} from "../contollers/BlogController.js";

const router = Router();
router.post("/create-blog", createBlog);
router.get("/get-user-all-blogs/:id", userGetAllBlogs);
router.post("/delete-blog", deleteBlog);
router.get("/get-all-blogs", getAllBlogs);
router.patch("/subscribe-user/:id", subscribeBlog);
router.patch("/like-blog/:id", likeBlog);
router.get("/get-blog-likes/:id", getLikes);
router.post("/comments", createComment);
router.patch("/unsubscribe-user/:id", unsubscribeBlog);
router.get("/get-blog-comments/:id", getBlogComment);
router.post("/replies", createReply);
router.patch("/update-blog-status/:id", updateBlogStatus);

export default router;
