-- CreateEnum
CREATE TYPE "hello-prisma"."Accessibility" AS ENUM ('block', 'unblock');

-- AlterTable
ALTER TABLE "hello-prisma"."User" ADD COLUMN     "access" "hello-prisma"."Accessibility" NOT NULL DEFAULT 'block';
