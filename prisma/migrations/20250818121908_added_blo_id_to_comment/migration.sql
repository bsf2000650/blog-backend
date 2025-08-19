/*
  Warnings:

  - Made the column `content` on table `Reply` required. This step will fail if there are existing NULL values in that column.

*/
-- AlterTable
ALTER TABLE "hello-prisma"."Comment" ADD COLUMN     "blogId" INTEGER;

-- AlterTable
ALTER TABLE "hello-prisma"."Reply" ALTER COLUMN "content" SET NOT NULL;

-- AddForeignKey
ALTER TABLE "hello-prisma"."Comment" ADD CONSTRAINT "Comment_blogId_fkey" FOREIGN KEY ("blogId") REFERENCES "hello-prisma"."Blog"("id") ON DELETE SET NULL ON UPDATE CASCADE;
