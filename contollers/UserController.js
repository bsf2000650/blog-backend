import prisma from "../config/db.js";

// Creating User (Sign-Up)
export const signUp = async (req, res) => {
  console.log(req.body);
  const { fullname, email, password, role } = req.body;
  const findUser = await prisma.user.findUnique({ where: { email: email } });

  if (findUser)
    return res.json({
      status: 400,
      message: "Email already taken. Please try another one.",
    });

  const newUser = await prisma.user.create({
    data: {
      fullname: fullname,
      email: email,
      password: password,
      role: role,
    },
  });
  console.log("Account created successfully");

  return res.json({
    status: 200,
    data: newUser,
    msg: "Account created successfully",
  });
};

export const login = async (req, res) => {
  const { email, password } = req.body;
  const findUser = await prisma.user.findUnique({
    where: { email: email, password: password },
  });
  console.log("Loign user found = ", findUser);

  return res.json({
    status: 200,
    data: findUser,
    message: "Logged In successfully",
  });
};

// Update User (Just Change role)

export const updateUserRole = async (req, res) => {
  const userId = req.params.id;
  const { role } = req.body;
  await prisma.user.update({
    where: { id: Number(userId) },
    data: { role },
  });
  console.log("Role", role);
  return res.json({ status: 200, message: "User role updated successfully" });
};

// Update User (Just Change access)

export const updateUserAccess = async (req, res) => {
  const userId = req.params.id;
  const { access } = req.body;
  await prisma.user.update({
    where: { id: Number(userId) },
    data: { access },
  });
  console.log("Access", access);
  return res.json({ status: 200, message: "Uesr access updated successfully" });
};

// Get All Users

export const getAllUsers = async (req, res) => {
  const users = await prisma.user.findMany({
    select: {
      id: true,
      fullname: true,
      email: true,
      role: true,
      access: true,
      created_at: true,
      subscriberedTos: true,
    },
  });

  return res.json({
    status: 200,
    data: users,
    message: "Successfully fetched all users",
  });
};
