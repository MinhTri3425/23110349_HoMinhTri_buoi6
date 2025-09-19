package com.example.demo.vn.iotstar.services;

import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.Page;

import com.example.demo.vn.iotstar.entity.User;



public interface UserService {
	  List<User> findAll();
	    Page<User> search(String keyword, int page, int size, String sortBy, String direction);
	    Optional<User> findById(int id);
	    User create(User user);
	    User update(int id, User input);
	    void deleteById(int id);
	    boolean existsById(int id);
	    User save(User user);
}
