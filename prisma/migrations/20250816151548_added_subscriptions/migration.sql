/*
  Warnings:

  - You are about to drop the column `confirmPassword` on the `User` table. All the data in the column will be lost.

*/
-- AlterTable
ALTER TABLE "hello-prisma"."User" DROP COLUMN "confirmPassword",
ADD COLUMN     "subscribedToId" INTEGER;

-- AddForeignKey
ALTER TABLE "hello-prisma"."User" ADD CONSTRAINT "User_subscribedToId_fkey" FOREIGN KEY ("subscribedToId") REFERENCES "hello-prisma"."User"("id") ON DELETE SET NULL ON UPDATE CASCADE;
