import prisma from "../config/db.js";

// Creating Blog
export const createBlog = async (req, res) => {
  const { title, coverImage, status, blogData, creatorId } = req.body;
  console.log("Creator Id", creatorId);
  const newBlog = await prisma.blog.create({
    data: {
      title,
      coverImage,
      status,
      creatorId,
      data: {
        create: blogData.map((item) => ({
          type: item.type,
          content: item.content || null,
        })),
      },
    },
    include: {
      data: true,
    },
  });
  console.log("New Blog", newBlog);

  res.status(201).json({
    success: true,
    message: "Blog Created successfully",
    blog: newBlog,
  });
};

export const subscribeBlog = async (req, res) => {
  const subscriberId = req.params.id;
  const { id } = req.body;

  const user = await prisma.user.findUnique({
    where: { id: Number(subscriberId) },
    select: { subscriberedTos: true },
  });

  if (!user) return res.send({ status: 404, error: "User not found" });
  if (user.subscriberedTos.includes(String(id)))
    return res.send({ status: 400, message: "Already subscribed" });

  const result = await prisma.user.update({
    where: {
      id: Number(subscriberId),
    },
    data: {
      subscriberedTos: {
        push: String(id),
      },
    },
    select: {
      subscriberedTos: true,
    },
  });
  console.log("Result", result);
  res.send({ status: 200, data: result, message: "Subscribed successfully" });
};

export const unsubscribeBlog = async (req, res) => {
  const subscriberId = req.params.id;
  const { id } = req.body;

  const user = await prisma.user.findUnique({
    where: { id: Number(subscriberId) },
    select: { subscriberedTos: true },
  });

  if (!user) return res.send({ status: 404, error: "User not found" });

  const filtered = user.subscriberedTos.filter((u) => Number(u) !== Number(id));

  console.log("User", filtered);

  const result = await prisma.user.update({
    where: { id: Number(subscriberId) },
    data: {
      subscriberedTos: filtered,
    },
    select: {
      subscriberedTos: true,
    },
  });

  res.send({ status: 200, data: result, message: "Subscribed successfully" });
};

export const getAllBlogs = async (req, res) => {
  const allBlogs = await prisma.blog.findMany();
  res.json({ status: 200, data: allBlogs, message: "Blogs send successfully" });
};

export const userGetAllBlogs = async (req, res) => {
  const userId = req.params.id;

  const user = await prisma.user.findUnique({
    where: {
      id: Number(userId),
    },
    select: {
      subscriberedTos: true,
    },
  });
  console.log(!user);
  if (!user) {
    return res.status(404).json({ message: "User not found" });
  }

  const userAllBlogs = await prisma.blog.findMany({
    where: {
      status: "accepted",
      OR: [
        { creatorId: Number(userId) },
        { creatorId: { in: user.subscriberedTos.map(Number) } },
      ],
    },
    select: {
      id: true,
      creatorId: true,
      title: true,
      coverImage: true,
      subscribedStatus: true,
      data: true,
    },
  });

  console.log("User All Blogs", userAllBlogs);

  if (!userAllBlogs)
    res.send({
      status: 200,
      data: userAllBlogs,
      message: "No blogs created yet",
    });

  res.json({
    status: 200,
    data: userAllBlogs,
    message: "Blogs fetched successfully",
  });
};

export const likeBlog = async (req, res) => {
  const blogId = req.params.id;
  const { id } = req.body;
  console.log("Blog Id", blogId, "id", id);

  const blog = await prisma.blog.findUnique({
    where: { id: Number(blogId) },
    select: { like: true },
  });

  console.log("blog", blog);

  if (blog.like.includes(String(id)))
    return res.send({
      status: 400,
      data: blog.like.length,
      message: "You have already liked",
    });

  const result = await prisma.blog.update({
    where: { id: Number(blogId) },
    data: {
      like: {
        push: String(id),
      },
    },
  });

  console.log("Result ", result);

  return res.send({ status: 200, data: blog.like.length });
};

export const getLikes = async (req, res) => {
  const blogId = req.params.id;
  const likes = await prisma.blog.findUnique({
    where: { id: Number(blogId) },
    select: { like: true },
  });

  console.log("Likes", likes, "Likes count ", likes.like.length);

  return res.send({
    status: 200,
    data: likes.like.length,
    message: "Likes received",
  });
};

export const deleteBlog = async (req, res) => {
  const { blogId } = req.params.id;
  console.log("Delete Blog Id -------> ", blogId);
};

// export const createComment = async (req, res) => {
//   const { content, commentorId, replies } = req.body.item;
//   const blogId = req.body.blogId;
//   const result = await prisma.comment.create({
//     data: {
//       content,
//       commentorId,
//       blogId,
//       looked: true,
//       data: {
//         create:
//           replies?.map((r) => ({
//             content: r.content,
//             replierId: r.replierId,
//           })) || [],
//       },
//     },
//     include: {
//       data: true,
//     },
//   });

//   console.log(content, commentorId, replies);

//   res.send({ status: 200, result, message: "Comment created" });
// };

// export const getBlogComment = async (req, res) => {
//   const id = req.params.id;
//   const data = await prisma.comment.findMany({
//     where: {
//       blogId: Number(id),
//     },
//     select: {
//       id: true,
//       content: true,
//       commentorId: true,
//       looked: true,
//       data: true,
//     },
//   });
//   res.send({ status: 200, data: data, message: "All comments recieved" });
// };

export const createComment = async (req, res) => {
  const { content, commentorId } = req.body.item;
  const blogId = req.body.blogId;

  const result = await prisma.comment.create({
    data: {
      content,
      commentorId,
      blogId,
      looked: true,
    },
  });

  res.send({ status: 200, result, message: "Comment created" });
};

export const createReply = async (req, res) => {
  const { content, replierId, commentId } = req.body.item;
  console.log("Content", content);

  const result = await prisma.reply.create({
    data: {
      content,
      replierId,
      commentId,
    },
  });

  res.send({ status: 200, result, message: "Reply created" });
};

export const getBlogComment = async (req, res) => {
  const id = req.params.id;

  const data = await prisma.comment.findMany({
    where: {
      blogId: Number(id),
    },
    include: {
      data: true,
    },
  });

  res.send({ status: 200, data, message: "All comments received" });
};

export const updateBlogStatus = async (req, res) => {
  const id = req.params.id;
  console.log("Blog Id", id);
  const { status } = req.body;
  console.log("Status ", status);

  const result = await prisma.blog.update({
    where: {
      id: Number(id),
    },
    data: {
      status: status,
    },
  });

  res.send({
    status: 200,
    data: result,
    message: "Status accepted successfully",
  });
};
