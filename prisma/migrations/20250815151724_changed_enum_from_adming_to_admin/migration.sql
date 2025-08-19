/*
  Warnings:

  - The values [adming] on the enum `Role` will be removed. If these variants are still used in the database, this will fail.

*/
-- AlterEnum
BEGIN;
CREATE TYPE "hello-prisma"."Role_new" AS ENUM ('user', 'moderator', 'admin');
ALTER TABLE "hello-prisma"."User" ALTER COLUMN "role" DROP DEFAULT;
ALTER TABLE "hello-prisma"."User" ALTER COLUMN "role" TYPE "hello-prisma"."Role_new" USING ("role"::text::"hello-prisma"."Role_new");
ALTER TYPE "hello-prisma"."Role" RENAME TO "Role_old";
ALTER TYPE "hello-prisma"."Role_new" RENAME TO "Role";
DROP TYPE "hello-prisma"."Role_old";
ALTER TABLE "hello-prisma"."User" ALTER COLUMN "role" SET DEFAULT 'user';
COMMIT;
