// src/main/java/.../entity/Video.java
package com.example.demo.vn.iotstar.entity;

import jakarta.persistence.*;
import lombok.*;

@Data @NoArgsConstructor @AllArgsConstructor
@Entity @Table(name = "videos")
public class Video {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer videoId;

    @Column(name="title", columnDefinition = "NVARCHAR(255)")
    private String title;

    @Column(name="description", columnDefinition = "NVARCHAR(MAX)")
    private String description;

    // Đường dẫn ảnh public (ví dụ: /images/abc.jpg)
    @Column(name="thumbnail", columnDefinition = "NVARCHAR(MAX)")
    private String thumbnail;

    // Link nguồn video (YouTube/Vimeo/internal…)
    @Column(name="source_url", columnDefinition = "NVARCHAR(500)")
    private String sourceUrl;
}
