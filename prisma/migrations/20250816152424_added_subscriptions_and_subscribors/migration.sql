/*
  Warnings:

  - You are about to drop the column `subscribedToId` on the `User` table. All the data in the column will be lost.

*/
-- DropForeignKey
ALTER TABLE "hello-prisma"."User" DROP CONSTRAINT "User_subscribedToId_fkey";

-- AlterTable
ALTER TABLE "hello-prisma"."User" DROP COLUMN "subscribedToId";

-- CreateTable
CREATE TABLE "hello-prisma"."_UserSubscriptions" (
    "A" INTEGER NOT NULL,
    "B" INTEGER NOT NULL,

    CONSTRAINT "_UserSubscriptions_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateIndex
CREATE INDEX "_UserSubscriptions_B_index" ON "hello-prisma"."_UserSubscriptions"("B");

-- AddForeignKey
ALTER TABLE "hello-prisma"."_UserSubscriptions" ADD CONSTRAINT "_UserSubscriptions_A_fkey" FOREIGN KEY ("A") REFERENCES "hello-prisma"."User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "hello-prisma"."_UserSubscriptions" ADD CONSTRAINT "_UserSubscriptions_B_fkey" FOREIGN KEY ("B") REFERENCES "hello-prisma"."User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
