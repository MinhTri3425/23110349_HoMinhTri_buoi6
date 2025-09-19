package com.example.demo.vn.iotstar.controllers;

import com.example.demo.vn.iotstar.entity.User;
import com.example.demo.vn.iotstar.services.UserService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import lombok.RequiredArgsConstructor;

import java.io.IOException;
import java.nio.file.*;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Controller
@RequestMapping("admin/users")
@RequiredArgsConstructor
public class UserController {

    private final UserService userService;

    @GetMapping("add")
    public String add(ModelMap model) {
        // có thể set sẵn 1 User rỗng nếu muốn
        // model.addAttribute("user", new User());
        return "admin/users/add";
    }

    @GetMapping("")
    public String list(ModelMap model,
                       @RequestParam(name = "name", required = false) String name) {
        List<User> list = StringUtils.hasText(name)
                ? userService.search(name, 0, 100, "userId", "ASC").getContent()
                : userService.findAll();
        model.addAttribute("users", list);
        return "admin/users/list";
    }

    @GetMapping("delete/{userId}")
    public String delete(@PathVariable("userId") int userId, RedirectAttributes ra) {
        userService.deleteById(userId);
        ra.addFlashAttribute("message", "Xoá thành công!");
        return "redirect:/admin/users";
    }

    @GetMapping("/edit/{userId}")
    public String edit(@PathVariable int userId, ModelMap model, RedirectAttributes ra) {
        return userService.findById(userId)
                .map(u -> { model.addAttribute("user", u); return "admin/users/add"; })
                .orElseGet(() -> { ra.addFlashAttribute("message", "Không tìm thấy user #" + userId);
                                   return "redirect:/admin/users"; });
    }

    @GetMapping("/view/{userId}")
    public String view(@PathVariable int userId, ModelMap model, RedirectAttributes ra) {
        Optional<User> opt = userService.findById(userId);
        if (opt.isEmpty()) {
            ra.addFlashAttribute("message", "Không tìm thấy user #" + userId);
            return "redirect:/admin/users";
        }
        model.addAttribute("user", opt.get());
        return "admin/users/view";
    }

    @PostMapping("/save")
    public String saveOrUpdate(@RequestParam(value = "id", required = false) Integer userId,
                               @RequestParam("userName") String userName,
                               @RequestParam(value = "imageFile", required = false) MultipartFile imageFile,
                               RedirectAttributes ra) throws IOException {

        // Có userId → update; không có → create
        User u = (userId != null)
                ? userService.findById(userId).orElse(new User())
                : new User();

        u.setUserName(userName);

        if (imageFile != null && !imageFile.isEmpty()) {
            String ext = org.springframework.util.StringUtils.getFilenameExtension(imageFile.getOriginalFilename());
            String filename = UUID.randomUUID().toString() + (ext != null ? "." + ext : "");
            Path uploadDir = Paths.get("uploads");
            Files.createDirectories(uploadDir);
            Files.copy(imageFile.getInputStream(), uploadDir.resolve(filename), StandardCopyOption.REPLACE_EXISTING);
            u.setImages("/images/" + filename);
        }

        userService.save(u);
        ra.addFlashAttribute("message", userId == null ? "Đã thêm mới!" : "Đã cập nhật!");
        return "redirect:/admin/users";
    }
}
