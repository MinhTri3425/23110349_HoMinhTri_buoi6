package com.example.demo.vn.iotstar.services;

import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.Page;

import com.example.demo.vn.iotstar.entity.Category;

public interface CategoryService {
	 // Lấy tất cả
    List<Category> findAll();

    // Phân trang + tìm kiếm theo tên (keyword có thể rỗng/null)
    Page<Category> search(String keyword, int page, int size, String sortBy, String direction);

    // Tìm theo id
    Optional<Category> findById(int id);

    // Tạo mới
    Category create(Category category);

    // Cập nhật
    Category update(int id, Category category);

    // Xóa
    void deleteById(int id);

    boolean existsById(int id);

    Category  save(Category c);
}
