package com.example.demo.vn.iotstar.services.impl;

import com.example.demo.vn.iotstar.entity.User;
import com.example.demo.vn.iotstar.repository.UserRepository;
import com.example.demo.vn.iotstar.services.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
@Transactional
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;

    @Override
    @Transactional(readOnly = true)
    public List<User> findAll() {
        // Sắp xếp theo userName cho dễ nhìn
        return userRepository.findAll(Sort.by(Sort.Direction.ASC, "userName"));
    }

    @Override
    @Transactional(readOnly = true)
    public Page<User> search(String keyword, int page, int size, String sortBy, String direction) {
        int p = Math.max(page, 0);
        int s = Math.max(size, 1);
        String sortField = (sortBy == null || sortBy.isBlank()) ? "userId" : sortBy;
        Sort.Direction dir = ("desc".equalsIgnoreCase(direction)) ? Sort.Direction.DESC : Sort.Direction.ASC;
        Pageable pageable = PageRequest.of(p, s, Sort.by(dir, sortField));

        if (keyword == null || keyword.isBlank()) {
            return userRepository.findAll(pageable);
        }
        return userRepository.findByUserNameContaining(keyword.trim(), pageable);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<User> findById(int id) {
        return userRepository.findById(id);
    }

    @Override
    public User create(User user) {
        // ép về 0 để JPA hiểu là insert mới
        user.setUserId(0);
        return userRepository.save(user);
    }

    @Override
    public User update(int id, User input) {
        User exist = userRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("User không tồn tại id=" + id));

        if (input.getUserName() != null) {
            exist.setUserName(input.getUserName());
        }
        if (input.getImages() != null) {
            exist.setImages(input.getImages());
        }
        return userRepository.save(exist);
    }

    @Override
    public void deleteById(int id) {
        if (!userRepository.existsById(id)) {
            throw new IllegalArgumentException("User không tồn tại id=" + id);
        }
        userRepository.deleteById(id);
    }

    @Override
    @Transactional(readOnly = true)
    public boolean existsById(int id) {
        return userRepository.existsById(id);
    }

    @Override
    public User save(User u) {
        return userRepository.save(u);
    }
}