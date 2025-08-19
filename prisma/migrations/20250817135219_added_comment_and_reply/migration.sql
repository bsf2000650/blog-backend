/*
  Warnings:

  - You are about to drop the `UserBlogs` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropTable
DROP TABLE "hello-prisma"."UserBlogs";

-- CreateTable
CREATE TABLE "hello-prisma"."Comment" (
    "id" SERIAL NOT NULL,
    "content" TEXT,
    "commentorId" INTEGER NOT NULL,

    CONSTRAINT "Comment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "hello-prisma"."Reply" (
    "id" SERIAL NOT NULL,
    "replierId" INTEGER NOT NULL,
    "content" TEXT,
    "commentId" INTEGER NOT NULL,

    CONSTRAINT "Reply_pkey" PRIMARY KEY ("id")
);

-- AddForeignKey
ALTER TABLE "hello-prisma"."Comment" ADD CONSTRAINT "Comment_commentorId_fkey" FOREIGN KEY ("commentorId") REFERENCES "hello-prisma"."User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "hello-prisma"."Reply" ADD CONSTRAINT "Reply_replierId_fkey" FOREIGN KEY ("replierId") REFERENCES "hello-prisma"."User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "hello-prisma"."Reply" ADD CONSTRAINT "Reply_commentId_fkey" FOREIGN KEY ("commentId") REFERENCES "hello-prisma"."Comment"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
