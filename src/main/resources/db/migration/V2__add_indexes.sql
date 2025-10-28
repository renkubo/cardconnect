-- ========================================
-- インデックス作成
-- Date: 2025-10-26
-- ========================================

-- users テーブル
CREATE INDEX idx_users_discord_id ON users(discord_id);
CREATE INDEX idx_users_discord_email ON users(discord_email);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_is_banned ON users(is_banned);
CREATE INDEX idx_users_created_at ON users(created_at DESC);
CREATE INDEX idx_users_ban_until ON users(ban_until) WHERE is_banned = TRUE;

-- auth_methods テーブル
CREATE INDEX idx_auth_methods_user_id ON auth_methods(user_id);
CREATE INDEX idx_auth_methods_auth_type ON auth_methods(auth_type);
CREATE INDEX idx_auth_methods_provider_id ON auth_methods(provider_id);

-- game_titles テーブル
CREATE INDEX idx_game_titles_game_type ON game_titles(game_type);
CREATE INDEX idx_game_titles_is_active ON game_titles(is_active);
CREATE INDEX idx_game_titles_display_order ON game_titles(display_order);

-- matchings テーブル
CREATE INDEX idx_matchings_room_id ON matchings(room_id);
CREATE INDEX idx_matchings_creator_id ON matchings(creator_id);
CREATE INDEX idx_matchings_game_title_id ON matchings(game_title_id);
CREATE INDEX idx_matchings_room_status ON matchings(room_status);
CREATE INDEX idx_matchings_matching_type ON matchings(matching_type);
CREATE INDEX idx_matchings_expires_at ON matchings(expires_at);
CREATE INDEX idx_matchings_created_at ON matchings(created_at DESC);
CREATE INDEX idx_matchings_is_public ON matchings(is_public);
CREATE INDEX idx_matchings_status_expires ON matchings(room_status, expires_at);
CREATE INDEX idx_matchings_public_active ON matchings(is_public, room_status) 
    WHERE is_public = TRUE AND room_status = 'WAITING';

-- match_histories テーブル
CREATE INDEX idx_match_histories_matching_id ON match_histories(matching_id);
CREATE INDEX idx_match_histories_user_id ON match_histories(user_id);
CREATE INDEX idx_match_histories_created_at ON match_histories(created_at DESC);

-- reports テーブル
CREATE INDEX idx_reports_reporter_id ON reports(reporter_id);
CREATE INDEX idx_reports_reported_id ON reports(reported_id);
CREATE INDEX idx_reports_matching_id ON reports(matching_id);
CREATE INDEX idx_reports_status ON reports(status);
CREATE INDEX idx_reports_created_at ON reports(created_at DESC);

-- discord_channels テーブル
CREATE INDEX idx_discord_channels_matching_id ON discord_channels(matching_id);
CREATE INDEX idx_discord_channels_channel_id ON discord_channels(channel_id);
CREATE INDEX idx_discord_channels_guild_id ON discord_channels(guild_id);
CREATE INDEX idx_discord_channels_is_active ON discord_channels(is_active);