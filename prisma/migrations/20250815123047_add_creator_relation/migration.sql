/*
  Warnings:

  - Added the required column `creator_id` to the `Blog` table without a default value. This is not possible if the table is not empty.

*/
-- CreateEnum
CREATE TYPE "hello-prisma"."Status" AS ENUM ('accepted', 'rejected');

-- AlterTable
ALTER TABLE "hello-prisma"."Blog" ADD COLUMN     "creator_id" INTEGER NOT NULL,
ADD COLUMN     "status" "hello-prisma"."Status" NOT NULL DEFAULT 'accepted';

-- CreateTable
CREATE TABLE "hello-prisma"."UserBlogs" (
    "id" SERIAL NOT NULL,
    "blogId" INTEGER NOT NULL,

    CONSTRAINT "UserBlogs_pkey" PRIMARY KEY ("id")
);

-- AddForeignKey
ALTER TABLE "hello-prisma"."Blog" ADD CONSTRAINT "Blog_creator_id_fkey" FOREIGN KEY ("creator_id") REFERENCES "hello-prisma"."User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
