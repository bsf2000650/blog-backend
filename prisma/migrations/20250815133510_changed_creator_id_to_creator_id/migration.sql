/*
  Warnings:

  - You are about to drop the column `creator_id` on the `Blog` table. All the data in the column will be lost.
  - Added the required column `creatorId` to the `Blog` table without a default value. This is not possible if the table is not empty.

*/
-- DropForeignKey
ALTER TABLE "hello-prisma"."Blog" DROP CONSTRAINT "Blog_creator_id_fkey";

-- AlterTable
ALTER TABLE "hello-prisma"."Blog" DROP COLUMN "creator_id",
ADD COLUMN     "creatorId" INTEGER NOT NULL;

-- AddForeignKey
ALTER TABLE "hello-prisma"."Blog" ADD CONSTRAINT "Blog_creatorId_fkey" FOREIGN KEY ("creatorId") REFERENCES "hello-prisma"."User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
