package com.cardconnect.controller;

import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.core.user.OAuth2User;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.cardconnect.entity.User;
import com.cardconnect.service.UserService;

@Controller
public class PageController {

	private final UserService userService;

	public PageController(UserService userService) {
		this.userService = userService;
	}

	// ルートアクセス → ログイン画面にリダイレクト
	@GetMapping("/")
	public String index() {
		return "redirect:/login";
	}

	// Discord OAuth2 ログイン画面
	@GetMapping("/login")
	public String login() {
		return "auth/login";
	}

	// ダッシュボード
	@GetMapping("/dashboard")
	public String dashboard(@AuthenticationPrincipal OAuth2User oauth2User, Model model) {
		if (oauth2User == null) {
			return "redirect:/login";
		}

		User user = userService.getOrCreateUser(oauth2User);
		model.addAttribute("avatarUrl", user.getDiscordAvatar());
		model.addAttribute("username", user.getPlayerName());
		model.addAttribute("discordName", user.getDiscordUsername());
		model.addAttribute("email", user.getDiscordEmail());
		model.addAttribute("role", user.getRole().name());
		return "dashboard";
	}
}
