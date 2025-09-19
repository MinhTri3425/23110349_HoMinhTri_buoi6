package com.example.demo.vn.iotstar.services.impl;

import lombok.RequiredArgsConstructor;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import  com.example.demo.vn.iotstar.entity.Category;
import  com.example.demo.vn.iotstar.repository.CategoryRepository;
import com.example.demo.vn.iotstar.services.CategoryService;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
@Transactional
public class CategoryServiceImpl implements CategoryService {
@Autowired
    private  CategoryRepository categoryRepository;

    @Override
    @Transactional(readOnly = true)
    public List<Category> findAll() {
        // Có thể sort theo tên nếu muốn:
        return categoryRepository.findAll(Sort.by(Sort.Direction.ASC, "categoryName"));
    }

    @Override
    @Transactional(readOnly = true)
    public Page<Category> search(String keyword, int page, int size, String sortBy, String direction) {
        // Chuẩn hóa tham số
        int p = Math.max(page, 0);
        int s = Math.max(size, 1);
        String sortField = (sortBy == null || sortBy.isBlank()) ? "id" : sortBy;
        Sort.Direction dir = ("desc".equalsIgnoreCase(direction)) ? Sort.Direction.DESC : Sort.Direction.ASC;
        Pageable pageable = PageRequest.of(p, s, Sort.by(dir, sortField));

        if (keyword == null || keyword.isBlank()) {
            return categoryRepository.findAll(pageable);
        }
        return categoryRepository.findByCategoryNameContaining(keyword.trim(), pageable);
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<Category> findById(int id) {
        return categoryRepository.findById(id);
    }

    @Override
    public Category create(Category category) {
        // Đảm bảo id về 0 để JPA hiểu là insert
        category.setId(0);
        return categoryRepository.save(category);
    }

    @Override
    public Category update(int id, Category input) {
        Category exist = categoryRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Category không tồn tại id=" + id));

        // Cập nhật field cho phép sửa
        if (input.getCategoryName() != null) {
            exist.setCategoryName(input.getCategoryName());
        }
        if (input.getImages() != null) {
            exist.setImages(input.getImages());
        }
        return categoryRepository.save(exist);
    }

    @Override
    public void deleteById(int id) {
        if (!categoryRepository.existsById(id)) {
            throw new IllegalArgumentException("Category không tồn tại id=" + id);
        }
        categoryRepository.deleteById(id);
    }

    @Override
    @Transactional(readOnly = true)
    public boolean existsById(int id) {
        return categoryRepository.existsById(id);
    }

	@Override
	public Category save(Category c) {
		return categoryRepository.save(c);
	}
}