CREATE TABLE `web_members` (
 `id` text PRIMARY KEY NOT NULL,
 `session_hash` text NOT NULL UNIQUE,
 `created_at` text DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')) NOT NULL
);
--> statement-breakpoint
CREATE TABLE `web_tracks` (
 `id` integer PRIMARY KEY NOT NULL,
 `title` text NOT NULL,
 `artists` text NOT NULL,
 `album` text NOT NULL,
 `genre` text,
 `seconds` integer DEFAULT 0 NOT NULL,
 `cover_url` text,
 `sort_order` integer NOT NULL,
 `album_json` text NOT NULL,
 `video_json` text NOT NULL
);
--> statement-breakpoint
CREATE TABLE `web_playlists` (
 `id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
 `member_id` text NOT NULL REFERENCES `web_members`(`id`) ON DELETE CASCADE,
 `title` text NOT NULL CHECK(length(trim(title)) BETWEEN 1 AND 150),
 `description` text DEFAULT '' NOT NULL,
 `is_public` integer DEFAULT 0 NOT NULL CHECK(is_public IN(0,1)),
 `created_at` text DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')) NOT NULL,
 `revision` integer DEFAULT 0 NOT NULL,
 `operation_token` text
);
--> statement-breakpoint
CREATE TABLE `web_playlist_songs` (
 `playlist_id` integer NOT NULL REFERENCES `web_playlists`(`id`) ON DELETE CASCADE,
 `song_id` integer NOT NULL REFERENCES `web_tracks`(`id`),
 `play_order` integer NOT NULL CHECK(play_order>0),
 PRIMARY KEY(playlist_id,song_id),
 UNIQUE(playlist_id,play_order)
);
--> statement-breakpoint
CREATE TABLE `web_favorites` (
 `member_id` text NOT NULL REFERENCES `web_members`(`id`) ON DELETE CASCADE,
 `song_id` integer NOT NULL REFERENCES `web_tracks`(`id`),
 PRIMARY KEY(member_id,song_id)
);
--> statement-breakpoint
CREATE TABLE `web_playlist_likes` (
 `member_id` text NOT NULL REFERENCES `web_members`(`id`) ON DELETE CASCADE,
 `playlist_id` integer NOT NULL REFERENCES `web_playlists`(`id`) ON DELETE CASCADE,
 PRIMARY KEY(member_id,playlist_id)
);
--> statement-breakpoint
CREATE TABLE `web_orders` (
 `id` text PRIMARY KEY NOT NULL,
 `member_id` text NOT NULL REFERENCES `web_members`(`id`) ON DELETE CASCADE,
 `amount_won` integer DEFAULT 4900 NOT NULL,
 `valid_until` text NOT NULL,
 `status` text DEFAULT 'PAID' NOT NULL CHECK(status IN('PAID','CANCELLED')),
 `created_at` text DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')) NOT NULL
);
