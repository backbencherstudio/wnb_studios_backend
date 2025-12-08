/*
  Warnings:

  - You are about to drop the `Content` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropForeignKey
ALTER TABLE "Content" DROP CONSTRAINT "Content_category_id_fkey";

-- DropForeignKey
ALTER TABLE "Favourite" DROP CONSTRAINT "Favourite_content_id_fkey";

-- DropForeignKey
ALTER TABLE "ratings" DROP CONSTRAINT "ratings_content_id_fkey";

-- AlterTable
ALTER TABLE "users" ADD COLUMN     "coins" INTEGER DEFAULT 0;

-- DropTable
DROP TABLE "Content";

-- DropEnum
DROP TYPE "Genra";

-- CreateTable
CREATE TABLE "contents" (
    "id" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3),
    "title" TEXT,
    "description" TEXT,
    "price" DECIMAL(65,30),
    "category_id" TEXT,
    "content_type" TEXT,
    "duration" TEXT,
    "content_status" "Content_status" NOT NULL DEFAULT 'draft',
    "directors" TEXT,
    "writers" TEXT,
    "production_companies" TEXT,
    "main_cast" TEXT,
    "userId" TEXT,
    "parent_id" TEXT,
    "thumbnail" TEXT,
    "video" TEXT,
    "is_premium" BOOLEAN DEFAULT false,
    "storage_provider" TEXT,
    "s3_bucket" TEXT,
    "s3_key" TEXT,
    "s3_thumb_key" TEXT,
    "original_name" TEXT,
    "file_size_bytes" BIGINT,
    "etag" TEXT,
    "checksum_sha256" TEXT,
    "status" "statusType" DEFAULT 'published',
    "type" TEXT DEFAULT '4k',
    "view_count" INTEGER DEFAULT 0,

    CONSTRAINT "contents_pkey" PRIMARY KEY ("id")
);

-- AddForeignKey
ALTER TABLE "Favourite" ADD CONSTRAINT "Favourite_content_id_fkey" FOREIGN KEY ("content_id") REFERENCES "contents"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "contents" ADD CONSTRAINT "contents_category_id_fkey" FOREIGN KEY ("category_id") REFERENCES "categories"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "contents" ADD CONSTRAINT "contents_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "contents" ADD CONSTRAINT "contents_parent_id_fkey" FOREIGN KEY ("parent_id") REFERENCES "contents"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ratings" ADD CONSTRAINT "ratings_content_id_fkey" FOREIGN KEY ("content_id") REFERENCES "contents"("id") ON DELETE SET NULL ON UPDATE CASCADE;
