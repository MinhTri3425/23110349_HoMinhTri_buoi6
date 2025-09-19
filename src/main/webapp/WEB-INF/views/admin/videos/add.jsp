<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
      <meta charset="UTF-8" />
      <title>${video != null && video.videoId != null ? 'Sửa video' : 'Thêm video'}</title>
      <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
      <style>
        body {
          background: #10141f;
          color: #e5e7eb
        }

        .card {
          background: #0b1220;
          border: 1px solid #1f2937
        }

        .form-control,
        .form-control:focus {
          background: #0b1220;
          color: #e5e7eb;
          border-color: #374151
        }

        .btn-primary {
          background: #2563eb;
          border: 0
        }

        .thumb {
          max-width: 220px;
          max-height: 140px;
          object-fit: cover;
          border-radius: 10px;
          border: 1px solid #374151
        }
      </style>
    </head>

    <body class="p-4">
      <div class="container">
        <h3 class="mb-3">${video != null && video.videoId != null ? 'Sửa video' : 'Thêm video'}</h3>

        <form action="<c:url value='/admin/videos/save'/>" method="post" enctype="multipart/form-data" class="row g-3">
          <input type="hidden" name="videoId" value="${video.videoId}" />

          <div class="col-12">
            <label class="form-label">Tiêu đề</label>
            <input class="form-control" name="title" value="${video.title}" required />
          </div>

          <div class="col-12">
            <label class="form-label">Mô tả</label>
            <textarea class="form-control" name="description" rows="4">${video.description}</textarea>
          </div>

          <div class="col-md-8">
            <label class="form-label">Nguồn video (URL)</label>
            <input class="form-control" name="sourceUrl" value="${video.sourceUrl}" placeholder="https://..." />
          </div>

          <div class="col-md-4">
            <label class="form-label">Thumbnail</label>
            <input class="form-control" type="file" name="thumbnailFile" accept="image/*" />
            <div class="mt-2">
              <c:if test="${not empty video.thumbnail}">
                <img class="thumb" src="<c:url value='${video.thumbnail}'/>" alt="thumb" />
              </c:if>
            </div>
          </div>

          <div class="col-12 d-flex gap-2">
            <a href="<c:url value='/admin/videos'/>" class="btn btn-outline-light">Danh sách</a>
            <button class="btn btn-primary">Lưu</button>
          </div>
        </form>
      </div>
    </body>

    </html>