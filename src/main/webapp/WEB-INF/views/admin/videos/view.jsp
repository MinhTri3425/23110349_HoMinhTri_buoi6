<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
      <meta charset="UTF-8" />
      <title>Chi tiết video</title>
      <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
      <style>
        body {
          background: #0b1220;
          color: #e5e7eb
        }

        .card {
          background: #0b1220;
          border: 1px solid #1f2937
        }

        .thumb {
          max-width: 320px;
          max-height: 200px;
          object-fit: cover;
          border-radius: 10px;
          border: 1px solid #374151
        }

        a.btn {
          border-color: #374151
        }
      </style>
    </head>

    <body class="p-4">
      <div class="container">
        <a class="btn btn-outline-secondary mb-3" href="<c:url value='/admin/videos'/>">← Danh sách</a>

        <div class="card p-4">
          <h3 class="mb-3">${video.title}</h3>
          <div class="mb-3">
            <c:if test="${not empty video.thumbnail}">
              <img class="thumb" src="<c:url value='${video.thumbnail}'/>" alt="${video.title}" />
            </c:if>
          </div>
          <p class="mb-2"><strong>Nguồn:</strong> <a target="_blank" href="${video.sourceUrl}">${video.sourceUrl}</a>
          </p>
          <p class="mb-0">${video.description}</p>
        </div>
      </div>
    </body>

    </html>