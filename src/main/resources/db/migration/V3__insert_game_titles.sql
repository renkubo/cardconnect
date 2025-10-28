-- ========================================
-- ゲームタイトル初期データ投入
-- Date: 2025-10-26
-- ========================================

INSERT INTO game_titles (title_name, title_name_en, game_type, publisher, display_order) VALUES
-- ========================================
-- アナログTCG（物理カードゲーム）
-- ========================================
('ポケモンカードゲーム', 'Pokémon TCG', 'ANALOG', 'ポケモン', 1),
('遊☆戯☆王OCG', 'Yu-Gi-Oh! OCG', 'ANALOG', 'KONAMI', 2),
('デュエル・マスターズ', 'Duel Masters', 'ANALOG', 'タカラトミー', 3),
('ヴァイスシュヴァルツ', 'Weiß Schwarz', 'ANALOG', 'ブシロード', 4),
('バトルスピリッツ', 'Battle Spirits', 'ANALOG', 'バンダイ', 5),
('カードファイト!! ヴァンガード', 'Cardfight!! Vanguard', 'ANALOG', 'ブシロード', 6),
('Z/X -Zillions of enemy X-', 'Z/X', 'ANALOG', 'ブロッコリー', 7),
('プレシャスメモリーズ', 'Precious Memories', 'ANALOG', 'ムービック', 8),
('lycee overture', 'Lycee Overture', 'ANALOG', 'シルバーブリッツ', 9),
('マジック：ザ・ギャザリング', 'Magic: The Gathering', 'ANALOG', 'Wizards of the Coast', 10),
('ディズニー ロルカナ', 'Disney Lorcana', 'ANALOG', 'Ravensburger', 11),
('ワンピースカードゲーム', 'ONE PIECE Card Game', 'ANALOG', 'バンダイ', 12),
('ユニオンアリーナ', 'UNION ARENA', 'ANALOG', 'ブシロード', 13),
('WIXOSS', 'WIXOSS', 'ANALOG', 'タカラトミー', 14),
('ガンダムウォー', 'Gundam War', 'ANALOG', 'バンダイ', 15),
('Reバース for you', 'Rebirth for You', 'ANALOG', 'ブシロード', 16),
('フューチャーカード バディファイト', 'Future Card Buddyfight', 'ANALOG', 'ブシロード', 17),
('ChaosTCG', 'ChaosTCG', 'ANALOG', 'ブロッコリー', 18),
('アクエリアンエイジ', 'Aquarian Age', 'ANALOG', 'ブロッコリー', 19),
('モンスターコレクション', 'Monster Collection', 'ANALOG', 'ホビージャパン', 20),

-- ========================================
-- デジタルTCG（オンラインカードゲーム）
-- ========================================
('ポケモンカードゲーム ポケカライブ', 'Pokémon TCG Live', 'DIGITAL', 'ポケモン', 101),
('遊戯王 マスターデュエル', 'Yu-Gi-Oh! Master Duel', 'DIGITAL', 'KONAMI', 102),
('Shadowverse', 'Shadowverse', 'DIGITAL', 'Cygames', 103),
('マジック：ザ・ギャザリング アリーナ', 'MTG Arena', 'DIGITAL', 'Wizards of the Coast', 104),
('デュエル・マスターズ プレイス', 'Duel Masters Play''s', 'DIGITAL', 'タカラトミー', 105),
('ゼノンザード', 'ZENONZARD', 'DIGITAL', 'バンダイナムコ', 106),
('コードオブジョーカー', 'Code of Joker', 'DIGITAL', 'セガ', 107),
('ガンダムトライエイジ', 'Gundam Try Age', 'DIGITAL', 'バンダイ', 108),
('Hearthstone', 'Hearthstone', 'DIGITAL', 'Blizzard', 109),
('Legends of Runeterra', 'Legends of Runeterra', 'DIGITAL', 'Riot Games', 110),
('Gwent', 'Gwent: The Witcher Card Game', 'DIGITAL', 'CD Projekt Red', 111),
('MARVEL SNAP', 'MARVEL SNAP', 'DIGITAL', 'Second Dinner', 112),
('The Elder Scrolls: Legends', 'TES: Legends', 'DIGITAL', 'Bethesda', 113),
('Artifact', 'Artifact', 'DIGITAL', 'Valve', 114),
('Eternal', 'Eternal Card Game', 'DIGITAL', 'Dire Wolf Digital', 115),
('グランブルーファンタジー', 'Granblue Fantasy', 'DIGITAL', 'Cygames', 116),
('モンスター・ストライク', 'Monster Strike', 'DIGITAL', 'mixi', 117),
('ドラゴンクエストライバルズ', 'Dragon Quest Rivals', 'DIGITAL', 'スクウェア・エニックス', 118),
('アルテイルネオ', 'Alteil Neo', 'DIGITAL', 'Dex Entertainment', 119),
('ドラゴンボールヒーローズ', 'Dragon Ball Heroes', 'DIGITAL', 'バンダイ', 120);

-- ========================================
-- 完了メッセージ
-- ========================================
DO $$
BEGIN
    RAISE NOTICE 'ゲームタイトル初期データ投入完了';
    RAISE NOTICE '登録件数: % 件', (SELECT COUNT(*) FROM game_titles);
END $$;