package com.example.demo.vn.iotstar.repository;

import java.util.List;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import com.example.demo.vn.iotstar.entity.User;

public interface UserRepository extends JpaRepository<User, Integer>{
	 List<User> findByUserNameContaining(String keyword);
	    Page<User> findByUserNameContaining(String keyword, Pageable pageable);
}
