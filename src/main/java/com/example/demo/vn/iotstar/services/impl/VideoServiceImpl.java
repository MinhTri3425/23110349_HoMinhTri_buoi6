// src/main/java/.../services/impl/VideoServiceImpl.java
package com.example.demo.vn.iotstar.services.impl;

import com.example.demo.vn.iotstar.entity.Video;
import com.example.demo.vn.iotstar.repository.VideoRepository;
import com.example.demo.vn.iotstar.services.VideoService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;

@Service
@RequiredArgsConstructor
@Transactional
public class VideoServiceImpl implements VideoService {
    private final VideoRepository repo;

    @Override @Transactional(readOnly = true)
    public List<Video> findAll() {
        return repo.findAll(Sort.by(Sort.Direction.ASC, "title"));
    }

    @Override @Transactional(readOnly = true)
    public Page<Video> search(String keyword, int page, int size, String sortBy, String direction) {
        int p = Math.max(page, 0);
        int s = Math.max(size, 1);
        String sortField = (sortBy == null || sortBy.isBlank()) ? "videoId" : sortBy;
        Sort.Direction dir = "desc".equalsIgnoreCase(direction) ? Sort.Direction.DESC : Sort.Direction.ASC;
        Pageable pageable = PageRequest.of(p, s, Sort.by(dir, sortField));
        if (keyword == null || keyword.isBlank()) return repo.findAll(pageable);
        return repo.findByTitleContaining(keyword.trim(), pageable);
    }

    @Override @Transactional(readOnly = true)
    public Optional<Video> findById(int id) { return repo.findById(id); }

    @Override
    public Video save(Video v) { return repo.save(v); }

    @Override
    public void deleteById(int id) { repo.deleteById(id); }

    @Override @Transactional(readOnly = true)
    public boolean existsById(int id) { return repo.existsById(id); }
}
