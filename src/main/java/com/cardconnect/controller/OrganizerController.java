package com.cardconnect.controller;

import java.util.List;

import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.core.user.OAuth2User;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.cardconnect.entity.AccountRole;
import com.cardconnect.entity.OrganizerRequest;
import com.cardconnect.entity.User;
import com.cardconnect.service.UserService;
import com.cardconnect.service.user.OrganizerRequestService;

@Controller
@RequestMapping("/organizer")
public class OrganizerController {

	private final OrganizerRequestService requestService;
	private final UserService userService;

	public OrganizerController(OrganizerRequestService requestService, UserService userService) {
		this.requestService = requestService;
		this.userService = userService;
	}

	// ビジターの申請ページ
	@GetMapping("/apply")
	public String showApplyPage(@AuthenticationPrincipal OAuth2User oauth2User, Model model) {
		if (oauth2User == null)
			return "redirect:/auth/login";
		User user = userService.getOrCreateUser(oauth2User);
		model.addAttribute("user", user);
		return "organizer/apply";
	}

	// 申請送信
	@PostMapping("/apply")
	public String submitApplication(@AuthenticationPrincipal OAuth2User oauth2User,
			@RequestParam(required = false) String reason) {
		if (oauth2User == null)
			return "redirect:/auth/login";
		User user = userService.getOrCreateUser(oauth2User);
		requestService.createRequest(user, reason);
		return "redirect:/organizer/thanks";
	}

	@GetMapping("/thanks")
	public String thanks() {
		return "organizer/thanks";
	}

	// マスター専用：承認・却下画面
	@GetMapping("/requests")
	public String listRequests(@AuthenticationPrincipal OAuth2User oauth2User, Model model) {
		User user = userService.getOrCreateUser(oauth2User);
		if (user.getRole() != AccountRole.MASTER) {
			return "redirect:/dashboard";
		}
		List<OrganizerRequest> pending = requestService.getPendingRequests();
		model.addAttribute("requests", pending);
		return "organizer/requests";
	}

	@PostMapping("/approve/{id}")
	public String approve(@PathVariable Long id) {
		requestService.approveRequest(id);
		return "redirect:/organizer/requests";
	}

	@PostMapping("/reject/{id}")
	public String reject(@PathVariable Long id) {
		requestService.rejectRequest(id);
		return "redirect:/organizer/requests";
	}
}
