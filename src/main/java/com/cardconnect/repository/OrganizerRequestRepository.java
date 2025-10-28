package com.cardconnect.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.cardconnect.entity.OrganizerRequest;
import com.cardconnect.entity.RequestStatus;

@Repository
public interface OrganizerRequestRepository extends JpaRepository<OrganizerRequest, Long> {

    Optional<OrganizerRequest> findByUserId(Long userId);

    List<OrganizerRequest> findByStatus(RequestStatus status);
}
