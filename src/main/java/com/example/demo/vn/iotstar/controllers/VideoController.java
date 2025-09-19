// src/main/java/.../controllers/VideoController.java
package com.example.demo.vn.iotstar.controllers;

import com.example.demo.vn.iotstar.entity.Video;
import com.example.demo.vn.iotstar.services.VideoService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.io.IOException;
import java.nio.file.*;
import java.util.*;

@Controller
@RequestMapping("admin/videos")
@RequiredArgsConstructor
public class VideoController {
    private final VideoService videoService;

    @GetMapping("add")
    public String add(ModelMap model) {
        return "admin/videos/add";
    }

    @GetMapping("")
    public String list(ModelMap model,
                       @RequestParam(name = "name", required = false) String name) {
        var list = StringUtils.hasText(name)
                ? videoService.search(name, 0, 100, "videoId", "ASC").getContent()
                : videoService.findAll();
        model.addAttribute("videos", list);
        return "admin/videos/list";
    }

    @GetMapping("/edit/{videoId}")
    public String edit(@PathVariable int videoId, ModelMap model, RedirectAttributes ra) {
        return videoService.findById(videoId)
                .map(v -> { model.addAttribute("video", v); return "admin/videos/add"; })
                .orElseGet(() -> { ra.addFlashAttribute("message", "Không tìm thấy video #"+videoId);
                                    return "redirect:/admin/videos"; });
    }

    @GetMapping("/view/{videoId}")
    public String view(@PathVariable int videoId, ModelMap model, RedirectAttributes ra) {
        return videoService.findById(videoId)
                .map(v -> { model.addAttribute("video", v); return "admin/videos/view"; })
                .orElseGet(() -> { ra.addFlashAttribute("message", "Không tìm thấy video #"+videoId);
                                    return "redirect:/admin/videos"; });
    }

    @GetMapping("delete/{videoId}")
    public String delete(@PathVariable int videoId, RedirectAttributes ra) {
        videoService.deleteById(videoId);
        ra.addFlashAttribute("message", "Xoá thành công!");
        return "redirect:/admin/videos";
    }

    @PostMapping("/save")
    public String saveOrUpdate(@RequestParam(value = "videoId", required = false) Integer videoId,
                               @RequestParam("title") String title,
                               @RequestParam(value = "description", required = false) String description,
                               @RequestParam(value = "sourceUrl", required = false) String sourceUrl,
                               @RequestParam(value = "thumbnailFile", required = false) MultipartFile thumbnailFile,
                               RedirectAttributes ra) throws IOException {

        Video v = (videoId != null)
                ? videoService.findById(videoId).orElse(new Video())
                : new Video();

        v.setTitle(title);
        v.setDescription(description);
        v.setSourceUrl(sourceUrl);

        if (thumbnailFile != null && !thumbnailFile.isEmpty()) {
            String ext = org.springframework.util.StringUtils.getFilenameExtension(thumbnailFile.getOriginalFilename());
            String filename = UUID.randomUUID().toString() + (ext != null ? "." + ext : "");
            Path uploadDir = Paths.get("uploads");
            Files.createDirectories(uploadDir);
            Files.copy(thumbnailFile.getInputStream(), uploadDir.resolve(filename), StandardCopyOption.REPLACE_EXISTING);
            v.setThumbnail("/images/" + filename); // public URL
        }

        videoService.save(v);
        ra.addFlashAttribute("message", videoId == null ? "Đã thêm mới!" : "Đã cập nhật!");
        return "redirect:/admin/videos";
    }
}
