package com.cardconnect.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.cardconnect.entity.User;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {
	Optional<User> findByDiscordId(String discordId);

	boolean existsByFriendCode(String friendCode); // ← 重複チェック用
}
