-- Users テーブル
CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    discord_id VARCHAR(50) UNIQUE NOT NULL,
    discord_username VARCHAR(100),
    discord_email VARCHAR(255),
    discord_avatar VARCHAR(500),
    username VARCHAR(30) NOT NULL,
    user_tag CHAR(4) UNIQUE NOT NULL,
    is_banned BOOLEAN DEFAULT FALSE,
    ban_until TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_users_discord_id ON users(discord_id);
CREATE INDEX idx_users_username_tag ON users(username, user_tag);

-- Auth Methods テーブル
CREATE TABLE auth_methods (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    auth_type VARCHAR(20) NOT NULL,
    external_id VARCHAR(100),
    password_hash VARCHAR(255),
    is_primary BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_id, auth_type)
);

CREATE INDEX idx_auth_methods_user_id ON auth_methods(user_id);
CREATE INDEX idx_auth_methods_external_id ON auth_methods(auth_type, external_id);

-- Matchings テーブル
CREATE TABLE matchings (
    id BIGSERIAL PRIMARY KEY,
    user1_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    user1_name VARCHAR(30),
    user2_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
    user2_name VARCHAR(30),
    game_title VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL,
    version BIGINT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_matchings_status ON matchings(status);
CREATE INDEX idx_matchings_game_title_status ON matchings(game_title, status);
CREATE INDEX idx_matchings_user1_status ON matchings(user1_id, status);
CREATE INDEX idx_matchings_created_at ON matchings(created_at);

-- Results テーブル
CREATE TABLE results (
    id BIGSERIAL PRIMARY KEY,
    match_id BIGINT NOT NULL REFERENCES matchings(id) ON DELETE CASCADE,
    winner_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    loser_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_results_winner_id ON results(winner_id);
CREATE INDEX idx_results_loser_id ON results(loser_id);
CREATE INDEX idx_results_match_id ON results(match_id);

-- Reports テーブル
CREATE TABLE reports (
    id BIGSERIAL PRIMARY KEY,
    reporter_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    reported_user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    reason TEXT NOT NULL,
    status VARCHAR(20) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP
);

CREATE INDEX idx_reports_status ON reports(status);
CREATE INDEX idx_reports_reported_user_id ON reports(reported_user_id);