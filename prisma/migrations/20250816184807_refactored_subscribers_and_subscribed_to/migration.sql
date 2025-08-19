/*
  Warnings:

  - You are about to drop the `_UserSubscriptions` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropForeignKey
ALTER TABLE "hello-prisma"."_UserSubscriptions" DROP CONSTRAINT "_UserSubscriptions_A_fkey";

-- DropForeignKey
ALTER TABLE "hello-prisma"."_UserSubscriptions" DROP CONSTRAINT "_UserSubscriptions_B_fkey";

-- AlterTable
ALTER TABLE "hello-prisma"."User" ADD COLUMN     "subscriberedTo" TEXT[],
ADD COLUMN     "subscribers" TEXT[];

-- DropTable
DROP TABLE "hello-prisma"."_UserSubscriptions";
