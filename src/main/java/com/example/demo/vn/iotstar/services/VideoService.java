// src/main/java/.../services/VideoService.java
package com.example.demo.vn.iotstar.services;

import com.example.demo.vn.iotstar.entity.Video;
import org.springframework.data.domain.Page;

import java.util.List;
import java.util.Optional;

public interface VideoService {
    List<Video> findAll();
    Page<Video> search(String keyword, int page, int size, String sortBy, String direction);
    Optional<Video> findById(int id);
    Video save(Video v);        // dùng chung cho create/update
    void deleteById(int id);
    boolean existsById(int id);
}
