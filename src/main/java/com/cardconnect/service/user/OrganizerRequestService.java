package com.cardconnect.service.user;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.cardconnect.entity.AccountRole;
import com.cardconnect.entity.OrganizerRequest;
import com.cardconnect.entity.RequestStatus;
import com.cardconnect.entity.User;
import com.cardconnect.repository.OrganizerRequestRepository;
import com.cardconnect.repository.UserRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class OrganizerRequestService {

	private final OrganizerRequestRepository organizerRequestRepository;
	private final UserRepository userRepository;

	@Transactional
	public OrganizerRequest createRequest(User user, String message) {
		Optional<OrganizerRequest> existing = organizerRequestRepository.findByUserId(user.getId());
		if (existing.isPresent()) {
			throw new IllegalStateException("すでに申請が存在します。");
		}

		OrganizerRequest request = new OrganizerRequest();
		request.setUser(user);
		request.setMessage(message);
		request.setStatus(RequestStatus.PENDING);
		request.setCreatedAt(LocalDateTime.now());
		request.setUpdatedAt(LocalDateTime.now());

		user.setOrganizerRequest(request); // 双方向関連

		return organizerRequestRepository.save(request);
	}

	public Optional<OrganizerRequest> getRequestByUser(User user) {
		return organizerRequestRepository.findByUserId(user.getId());
	}

	public List<OrganizerRequest> getAllRequests() {
		return organizerRequestRepository.findAll();
	}

	public List<OrganizerRequest> getPendingRequests() {
		return organizerRequestRepository.findByStatus(RequestStatus.PENDING);
	}

	@Transactional
	public void approveRequest(Long requestId) {
		OrganizerRequest request = organizerRequestRepository.findById(requestId)
				.orElseThrow(() -> new IllegalArgumentException("申請が見つかりません。"));

		request.setStatus(RequestStatus.APPROVED);
		request.setUpdatedAt(LocalDateTime.now());
		organizerRequestRepository.save(request);

		User user = request.getUser();
		user.setRole(AccountRole.MASTER);
		userRepository.save(user);
	}

	@Transactional
	public void rejectRequest(Long requestId) {
		OrganizerRequest request = organizerRequestRepository.findById(requestId)
				.orElseThrow(() -> new IllegalArgumentException("申請が見つかりません。"));

		request.setStatus(RequestStatus.REJECTED);
		request.setUpdatedAt(LocalDateTime.now());
		organizerRequestRepository.save(request);
	}
}
