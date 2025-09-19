package com.example.demo.vn.iotstar.controllers;

import java.io.IOException;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.demo.vn.iotstar.entity.Category;
import com.example.demo.vn.iotstar.services.CategoryService;

import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.nio.file.*;
import java.util.UUID;

@Controller
@RequestMapping("admin/categories")
public class CategoryController {
	@Autowired
	CategoryService categoryService;

	@GetMapping("add")
	public String add(ModelMap model) {
		return "admin/categories/add";
	}

	@GetMapping("delete/{categoryId}")
	public String delete(@PathVariable("categoryId") int categoryId,RedirectAttributes ra) {
		categoryService.deleteById(categoryId);
		 ra.addFlashAttribute("message", "Xoá thành công!");
		return "redirect:/admin/categories";
	}

	@GetMapping("")
	public String list(ModelMap model,
	                   @RequestParam(name = "name", required = false) String name) {
	    List<Category> list = org.springframework.util.StringUtils.hasText(name)
	            ? categoryService.search(name, 0, 100, "id", "ASC").getContent()
	            : categoryService.findAll();
	    model.addAttribute("categories", list);
	    return "admin/categories/list";
	}

	
    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Integer id, ModelMap model, RedirectAttributes ra) {
        return categoryService.findById(id)
            .map(c -> { model.addAttribute("category", c); return "admin/categories/add"; })
            .orElseGet(() -> { ra.addFlashAttribute("message","Không tìm thấy danh mục #"+id);
                               return "redirect:/admin/categories"; });
    }

	    /** Xem chi tiết */
	    @GetMapping("/view/{id}")
	    public String view(@PathVariable Integer id, ModelMap model, RedirectAttributes ra) {
	        Optional<Category> opt = categoryService.findById(id);
	        if (opt.isEmpty()) {
	            ra.addFlashAttribute("message", "Không tìm thấy danh mục #" + id);
	            return "redirect:/admin/categories";
	        }
	        model.addAttribute("category", opt.get());
	        return "admin/categories/view";
	    }
	
	@PostMapping("/save")
	public String saveOrUpdate(@RequestParam(value = "id", required = false) Integer id,
	                           @RequestParam("categoryName") String name,
	                           @RequestParam(value = "imageFile", required = false) MultipartFile imageFile,
	                           RedirectAttributes ra) throws IOException {

	    // Có id -> lấy bản ghi cũ để UPDATE, không có -> tạo mới
	    Category c = (id != null)
	            ? categoryService.findById(id).orElse(new Category())
	            : new Category();

	    c.setCategoryName(name);

	    // Chỉ cập nhật ảnh khi người dùng chọn file mới
	    if (imageFile != null && !imageFile.isEmpty()) {
	        String ext = StringUtils.getFilenameExtension(imageFile.getOriginalFilename());
	        String filename = java.util.UUID.randomUUID().toString() + (ext != null ? "." + ext : "");
	        java.nio.file.Path uploadDir = java.nio.file.Paths.get("uploads");
	        java.nio.file.Files.createDirectories(uploadDir);
	        java.nio.file.Files.copy(imageFile.getInputStream(),
	                uploadDir.resolve(filename),
	                java.nio.file.StandardCopyOption.REPLACE_EXISTING);
	        c.setImages("/images/" + filename);
	    }

	    categoryService.save(c);
	    ra.addFlashAttribute("message", id == null ? "Đã thêm mới!" : "Đã cập nhật!");
	    return "redirect:/admin/categories"; // quay về trang list
	}

}