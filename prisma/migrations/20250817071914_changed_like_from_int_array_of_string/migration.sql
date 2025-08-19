/*
  Warnings:

  - The `like` column on the `Blog` table would be dropped and recreated. This will lead to data loss if there is data in the column.

*/
-- AlterTable
ALTER TABLE "hello-prisma"."Blog" DROP COLUMN "like",
ADD COLUMN     "like" TEXT[] DEFAULT ARRAY[]::TEXT[];
