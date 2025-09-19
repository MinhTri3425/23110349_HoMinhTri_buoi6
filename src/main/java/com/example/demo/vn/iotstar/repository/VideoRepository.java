// src/main/java/.../repository/VideoRepository.java
package com.example.demo.vn.iotstar.repository;

import com.example.demo.vn.iotstar.entity.Video;
import org.springframework.data.domain.*;
import org.springframework.data.jpa.repository.JpaRepository;

public interface VideoRepository extends JpaRepository<Video, Integer> {
    Page<Video> findByTitleContaining(String keyword, Pageable pageable);
}
