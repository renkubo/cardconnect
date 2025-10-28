package com.cardconnect.entity;

import java.time.LocalDateTime;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;

@Entity
@Table(name = "users")
public class User {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	@Column(nullable = false, unique = true)
	private String discordId;

	private String discordUsername;
	private String discordEmail;
	private String discordAvatar;

	@Column(nullable = false)
	private String playerName;

	@Column(name = "friend_code", length = 32, unique = true)
	private String friendCode;

	@Enumerated(EnumType.STRING)
	@Column(length = 20, nullable = false)
	private AccountRole role = AccountRole.VISITOR;

	private LocalDateTime createdAt;
	private LocalDateTime updatedAt;

	@OneToOne(mappedBy = "user", fetch = FetchType.LAZY, cascade = CascadeType.ALL)
	private OrganizerRequest organizerRequest;

	// getter / setter
	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getDiscordId() {
		return discordId;
	}

	public void setDiscordId(String discordId) {
		this.discordId = discordId;
	}

	public String getDiscordUsername() {
		return discordUsername;
	}

	public void setDiscordUsername(String discordUsername) {
		this.discordUsername = discordUsername;
	}

	public String getDiscordEmail() {
		return discordEmail;
	}

	public void setDiscordEmail(String discordEmail) {
		this.discordEmail = discordEmail;
	}

	public String getDiscordAvatar() {
		return discordAvatar;
	}

	public void setDiscordAvatar(String discordAvatar) {
		this.discordAvatar = discordAvatar;
	}

	public String getPlayerName() {
		return playerName;
	}

	public void setPlayerName(String playerName) {
		this.playerName = playerName;
	}

	public String getFriendCode() {
		return friendCode;
	}

	public void setFriendCode(String friendCode) {
		this.friendCode = friendCode;
	}

	public AccountRole getRole() {
		return role;
	}

	public void setRole(AccountRole role) {
		this.role = role;
	}

	public LocalDateTime getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(LocalDateTime createdAt) {
		this.createdAt = createdAt;
	}

	public LocalDateTime getUpdatedAt() {
		return updatedAt;
	}

	public void setUpdatedAt(LocalDateTime updatedAt) {
		this.updatedAt = updatedAt;
	}

	public OrganizerRequest getOrganizerRequest() {
		return organizerRequest;
	}

	public void setOrganizerRequest(OrganizerRequest organizerRequest) {
		this.organizerRequest = organizerRequest;
	}
}
