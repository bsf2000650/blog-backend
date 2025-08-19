/*
  Warnings:

  - You are about to drop the column `subscriberedTo` on the `User` table. All the data in the column will be lost.

*/
-- AlterTable
ALTER TABLE "hello-prisma"."User" DROP COLUMN "subscriberedTo",
ADD COLUMN     "subscriberedTos" TEXT[];
