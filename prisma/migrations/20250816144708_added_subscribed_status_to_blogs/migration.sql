-- CreateEnum
CREATE TYPE "hello-prisma"."SubscribedStatus" AS ENUM ('subscribed', 'unsubscribed');

-- AlterTable
ALTER TABLE "hello-prisma"."Blog" ADD COLUMN     "subscribedStatus" "hello-prisma"."SubscribedStatus" NOT NULL DEFAULT 'unsubscribed';
