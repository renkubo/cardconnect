-- ========================================
-- CardConnect 初期スキーマ
-- Version: 1.0
-- Date: 2025-10-26
-- ========================================

-- すべてのテーブルを削除（開発環境用）
DROP TABLE IF EXISTS organizer_requests CASCADE;
DROP TABLE IF EXISTS discord_channels CASCADE;
DROP TABLE IF EXISTS reports CASCADE;
DROP TABLE IF EXISTS match_histories CASCADE;
DROP TABLE IF EXISTS matchings CASCADE;
DROP TABLE IF EXISTS auth_methods CASCADE;
DROP TABLE IF EXISTS game_titles CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- ========================================
-- 1. users テーブル
-- ========================================
CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    discord_id VARCHAR(100) NOT NULL,
    discord_username VARCHAR(100) NOT NULL,
    discord_email VARCHAR(255),
    discord_avatar VARCHAR(255),
    username VARCHAR(100),
    player_name VARCHAR(100),
    user_tag VARCHAR(50),
    friend_code VARCHAR(50),
    role VARCHAR(20) NOT NULL DEFAULT 'GENERAL' CHECK (role IN ('GENERAL', 'ORGANIZER', 'ADMIN')),
    is_banned BOOLEAN NOT NULL DEFAULT FALSE,
    ban_until TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uk_discord_id UNIQUE (discord_id)
);

-- ========================================
-- 2. auth_methods テーブル
-- ========================================
CREATE TABLE auth_methods (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    auth_type VARCHAR(20) NOT NULL CHECK (auth_type IN ('DISCORD', 'LOCAL')),
    provider_id VARCHAR(100),
    access_token TEXT,
    refresh_token TEXT,
    token_expires_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_id, auth_type)
);

-- ========================================
-- 3. game_titles テーブル
-- ========================================
CREATE TABLE game_titles (
    id BIGSERIAL PRIMARY KEY,
    title_name VARCHAR(100) NOT NULL UNIQUE,
    title_name_en VARCHAR(100),
    game_type VARCHAR(20) NOT NULL CHECK (game_type IN ('ANALOG', 'DIGITAL')),
    publisher VARCHAR(100),
    icon_url TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    display_order INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ========================================
-- 4. matchings テーブル
-- ========================================
CREATE TABLE matchings (
    id BIGSERIAL PRIMARY KEY,
    room_id VARCHAR(10) NOT NULL UNIQUE,
    creator_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    game_title_id BIGINT NOT NULL REFERENCES game_titles(id),
    rule_text TEXT,
    rule_template_id BIGINT,
    max_participants INT NOT NULL DEFAULT 2 CHECK (max_participants > 0 AND max_participants <= 10),
    current_participants INT NOT NULL DEFAULT 1,
    password_hash VARCHAR(255),
    has_password BOOLEAN NOT NULL DEFAULT FALSE,
    matching_type VARCHAR(20) NOT NULL CHECK (matching_type IN ('ONLINE', 'QR_ROOM', 'EVENT')),
    room_status VARCHAR(20) NOT NULL DEFAULT 'WAITING' CHECK (room_status IN ('WAITING', 'MATCHED', 'IN_PROGRESS', 'CLOSED', 'EXPIRED')),
    memo TEXT,
    is_public BOOLEAN NOT NULL DEFAULT TRUE,
    discord_channel_id VARCHAR(100),
    is_discord_created BOOLEAN NOT NULL DEFAULT FALSE,
    qr_code_path VARCHAR(255),
    is_qr_generated BOOLEAN NOT NULL DEFAULT FALSE,
    duration_minutes INT NOT NULL DEFAULT 30 CHECK (duration_minutes BETWEEN 5 AND 60),
    expires_at TIMESTAMP NOT NULL,
    matched_at TIMESTAMP,
    closed_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ========================================
-- 5. match_histories テーブル
-- ========================================
CREATE TABLE match_histories (
    id BIGSERIAL PRIMARY KEY,
    matching_id BIGINT NOT NULL REFERENCES matchings(id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    result VARCHAR(20) CHECK (result IN ('WIN', 'LOSE', 'DRAW')),
    score INT,
    rank INT CHECK (rank > 0),
    memo TEXT,
    joined_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(matching_id, user_id)
);

-- ========================================
-- 6. reports テーブル
-- ========================================
CREATE TABLE reports (
    id BIGSERIAL PRIMARY KEY,
    reporter_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    reported_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    matching_id BIGINT REFERENCES matchings(id) ON DELETE SET NULL,
    report_type VARCHAR(20) NOT NULL CHECK (report_type IN ('HARASSMENT', 'CHEAT', 'SPAM', 'OTHER')),
    reason TEXT NOT NULL,
    evidence_url TEXT,
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'REVIEWING', 'RESOLVED', 'DISMISSED')),
    admin_comment TEXT,
    reviewed_by BIGINT REFERENCES users(id),
    reviewed_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CHECK (reporter_id != reported_id)
);

-- ========================================
-- 7. discord_channels テーブル
-- ========================================
CREATE TABLE discord_channels (
    id BIGSERIAL PRIMARY KEY,
    matching_id BIGINT NOT NULL REFERENCES matchings(id) ON DELETE CASCADE,
    channel_id VARCHAR(100) NOT NULL UNIQUE,
    channel_name VARCHAR(100) NOT NULL,
    guild_id VARCHAR(100) NOT NULL,
    invite_url TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    deleted_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ========================================
-- コメント追加
-- ========================================
COMMENT ON TABLE users IS 'ユーザー情報（Discord OAuth認証ベース）';
COMMENT ON COLUMN users.discord_id IS 'Discord固有のユーザーID';
COMMENT ON COLUMN users.discord_username IS 'Discordのユーザー名';
COMMENT ON COLUMN users.discord_email IS 'Discordに登録されたメールアドレス';
COMMENT ON COLUMN users.discord_avatar IS 'Discordアバター画像のURL';
COMMENT ON COLUMN users.username IS 'アプリ内でのカスタムユーザー名';
COMMENT ON COLUMN users.player_name IS 'ゲーム内プレイヤー名';
COMMENT ON COLUMN users.user_tag IS 'ユーザータグ（識別用）';
COMMENT ON COLUMN users.friend_code IS 'フレンドコード（ゲーム連携用）';
COMMENT ON COLUMN users.role IS 'ユーザー権限（GENERAL/ORGANIZER/ADMIN）';
COMMENT ON COLUMN users.is_banned IS 'BAN状態フラグ';
COMMENT ON COLUMN users.ban_until IS 'BAN期限（NULL=永久BAN、期限指定=一時BAN）';

COMMENT ON TABLE auth_methods IS '認証方法管理（Discord OAuth等）';
COMMENT ON TABLE game_titles IS 'ゲームタイトルマスタ';
COMMENT ON TABLE matchings IS 'マッチング/ルーム情報';
COMMENT ON TABLE match_histories IS '対戦履歴';
COMMENT ON TABLE reports IS '通報情報';
COMMENT ON TABLE discord_channels IS 'Discordチャンネル管理';