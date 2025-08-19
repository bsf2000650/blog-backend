/*
  Warnings:

  - The `role` column on the `User` table would be dropped and recreated. This will lead to data loss if there is data in the column.

*/
-- CreateEnum
CREATE TYPE "hello-prisma"."Role" AS ENUM ('user', 'moderator', 'adming');

-- AlterTable
ALTER TABLE "hello-prisma"."User" DROP COLUMN "role",
ADD COLUMN     "role" "hello-prisma"."Role" NOT NULL DEFAULT 'user';
