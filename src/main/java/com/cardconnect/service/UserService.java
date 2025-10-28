package com.cardconnect.service;

import java.time.LocalDateTime;
import java.util.Random;

import org.springframework.security.oauth2.core.user.OAuth2User;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.cardconnect.entity.AccountRole;
import com.cardconnect.entity.User;
import com.cardconnect.repository.UserRepository;

@Service
public class UserService {

	private final UserRepository userRepository;

	private static final String MASTER_DISCORD_ID = "578199124151631883"; // あなたのDiscordID
	private static final String MASTER_FRIEND_CODE = "MASTER123";

	public UserService(UserRepository userRepository) {
		this.userRepository = userRepository;
	}

	@Transactional
	public User getOrCreateUser(OAuth2User oauth2User) {
		String discordId = oauth2User.getAttribute("id");
		String username = oauth2User.getAttribute("username");
		String globalName = oauth2User.getAttribute("global_name");
		String displayName = (globalName != null && !globalName.isBlank()) ? globalName : username;
		String email = oauth2User.getAttribute("email");
		String avatar = oauth2User.getAttribute("avatar");
		String avatarUrl = (avatar != null && discordId != null)
				? "https://cdn.discordapp.com/avatars/" + discordId + "/" + avatar + ".png"
				: null;

		return userRepository.findByDiscordId(discordId)
				.map(user -> {
					user.setDiscordUsername(username);
					user.setDiscordEmail(email);
					user.setDiscordAvatar(avatarUrl);
					user.setUpdatedAt(LocalDateTime.now());

					if (MASTER_DISCORD_ID.equals(discordId)) {
						user.setFriendCode(MASTER_FRIEND_CODE);
						user.setRole(AccountRole.MASTER);
					} else if (user.getFriendCode() == null || user.getFriendCode().isBlank()) {
						user.setFriendCode(generateUniqueFriendCode());
						if (user.getRole() == null)
							user.setRole(AccountRole.VISITOR);
					}

					return userRepository.save(user);
				})
				.orElseGet(() -> {
					User newUser = new User();
					newUser.setDiscordId(discordId);
					newUser.setDiscordUsername(username);
					newUser.setDiscordEmail(email);
					newUser.setDiscordAvatar(avatarUrl);
					newUser.setPlayerName(displayName);
					newUser.setFriendCode(
							MASTER_DISCORD_ID.equals(discordId) ? MASTER_FRIEND_CODE : generateUniqueFriendCode());
					newUser.setRole(MASTER_DISCORD_ID.equals(discordId) ? AccountRole.MASTER : AccountRole.VISITOR);
					newUser.setCreatedAt(LocalDateTime.now());
					newUser.setUpdatedAt(LocalDateTime.now());
					return userRepository.save(newUser);
				});
	}

	@Transactional
	public User updatePlayerProfile(Long userId, String playerName) {
		User user = userRepository.findById(userId)
				.orElseThrow(() -> new RuntimeException("User not found"));

		user.setPlayerName(playerName);

		// FriendCode が未設定の場合は生成
		if (user.getFriendCode() == null || user.getFriendCode().isBlank()) {
			if (MASTER_DISCORD_ID.equals(user.getDiscordId())) {
				user.setFriendCode(MASTER_FRIEND_CODE);
			} else {
				user.setFriendCode(generateUniqueFriendCode());
			}
		}

		user.setUpdatedAt(LocalDateTime.now());
		return userRepository.save(user);
	}

	private String generateUniqueFriendCode() {
		String code;
		do {
			code = randomFriendCode();
		} while (userRepository.existsByFriendCode(code));
		return code;
	}

	private String randomFriendCode() {
		String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
		StringBuilder sb = new StringBuilder();
		Random random = new Random();
		for (int i = 0; i < 8; i++) {
			sb.append(chars.charAt(random.nextInt(chars.length())));
		}
		return sb.toString();
	}
}
