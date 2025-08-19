-- CreateTable
CREATE TABLE "hello-prisma"."Blog" (
    "id" SERIAL NOT NULL,
    "title" TEXT NOT NULL,
    "coverImage" TEXT NOT NULL,

    CONSTRAINT "Blog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "hello-prisma"."BlogData" (
    "id" SERIAL NOT NULL,
    "type" TEXT NOT NULL,
    "content" TEXT,
    "blogId" INTEGER NOT NULL,

    CONSTRAINT "BlogData_pkey" PRIMARY KEY ("id")
);

-- AddForeignKey
ALTER TABLE "hello-prisma"."BlogData" ADD CONSTRAINT "BlogData_blogId_fkey" FOREIGN KEY ("blogId") REFERENCES "hello-prisma"."Blog"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
