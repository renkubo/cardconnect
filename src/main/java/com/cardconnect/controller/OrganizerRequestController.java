package com.cardconnect.controller;

import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.core.user.OAuth2User;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.cardconnect.entity.User;
import com.cardconnect.service.UserService;
import com.cardconnect.service.user.OrganizerRequestService;

import lombok.RequiredArgsConstructor;

@Controller
@RequestMapping("/organizer")
@RequiredArgsConstructor
public class OrganizerRequestController {

	private final OrganizerRequestService organizerRequestService;
	private final UserService userService;

	@GetMapping("/request")
	public String showRequestForm(@AuthenticationPrincipal OAuth2User oauth2User, Model model) {
		if (oauth2User == null)
			return "redirect:/auth/login";

		User user = userService.getOrCreateUser(oauth2User);
		model.addAttribute("user", user);

		organizerRequestService.getRequestByUser(user)
				.ifPresent(req -> model.addAttribute("existingRequest", req));

		return "organizer/request_form";
	}

	@PostMapping("/request")
	public String submitRequest(@AuthenticationPrincipal OAuth2User oauth2User,
			@RequestParam("message") String message,
			Model model) {
		if (oauth2User == null)
			return "redirect:/auth/login";

		User user = userService.getOrCreateUser(oauth2User);

		try {
			organizerRequestService.createRequest(user, message);
			model.addAttribute("success", "申請を送信しました。審査結果をお待ちください。");
		} catch (IllegalStateException e) {
			model.addAttribute("error", e.getMessage());
		}

		return "organizer/request_form";
	}

	@GetMapping("/admin/requests")
	public String listAllRequests(@AuthenticationPrincipal OAuth2User oauth2User, Model model) {
		if (oauth2User == null)
			return "redirect:/auth/login";

		User user = userService.getOrCreateUser(oauth2User);
		if (user.getRole() != com.cardconnect.entity.AccountRole.MASTER) {
			return "redirect:/dashboard";
		}

		model.addAttribute("requests", organizerRequestService.getAllRequests());
		return "organizer/request_list";
	}

	@PostMapping("/admin/approve/{id}")
	public String approveRequest(@PathVariable Long id) {
		organizerRequestService.approveRequest(id);
		return "redirect:/organizer/admin/requests";
	}

	@PostMapping("/admin/reject/{id}")
	public String rejectRequest(@PathVariable Long id) {
		organizerRequestService.rejectRequest(id);
		return "redirect:/organizer/admin/requests";
	}
}
