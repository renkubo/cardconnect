package com.cardconnect.controller;

import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.core.user.OAuth2User;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.cardconnect.entity.AccountRole;
import com.cardconnect.entity.User;
import com.cardconnect.service.UserService;

import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor
public class UserController {

	private final UserService userService;

	// プロフィール表示
	@GetMapping("/profile")
	public String profile(@AuthenticationPrincipal OAuth2User oauth2User, Model model) {
		if (oauth2User == null) {
			return "redirect:/login";
		}

		User currentUser = userService.getOrCreateUser(oauth2User);
		model.addAttribute("user", currentUser);

		model.addAttribute("isVisitor", currentUser.getRole() == AccountRole.VISITOR);
		model.addAttribute("isOrganizer", currentUser.getRole() == AccountRole.ORGANIZER);
		model.addAttribute("isMaster", currentUser.getRole() == AccountRole.MASTER);

		return "user/profile";
	}

	// プロフィール編集画面
	@GetMapping("/profile/edit")
	public String editProfile(@AuthenticationPrincipal OAuth2User oauth2User, Model model) {
		if (oauth2User == null) {
			return "redirect:/login";
		}

		User currentUser = userService.getOrCreateUser(oauth2User);
		model.addAttribute("user", currentUser);
		return "user/profile_edit";
	}

	// プロフィール更新処理
	@PostMapping("/profile/edit")
	public String updateProfile(@AuthenticationPrincipal OAuth2User oauth2User,
			@RequestParam String playerName,
			Model model) {
		if (oauth2User == null) {
			return "redirect:/login";
		}

		// OAuth2User から User を取得
		User currentUser = userService.getOrCreateUser(oauth2User);

		// プロフィール更新
		User updatedUser = userService.updatePlayerProfile(currentUser.getId(), playerName);

		model.addAttribute("user", updatedUser);
		model.addAttribute("success", "プロフィールを更新しました");
		return "user/profile";
	}
}
