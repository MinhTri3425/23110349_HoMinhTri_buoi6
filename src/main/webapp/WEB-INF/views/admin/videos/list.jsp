<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
      <!DOCTYPE html>
      <html lang="vi">

      <head>
        <meta charset="UTF-8" />
        <title>Videos</title>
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

          .table {
            color: #e5e7eb
          }

          .thumb {
            width: 64px;
            height: 40px;
            object-fit: cover;
            border-radius: 6px;
            border: 1px solid #374151;
            background: #0b1220
          }

          .form-control {
            background: #0b1220;
            color: #e5e7eb;
            border-color: #374151
          }

          .btn-primary {
            background: #2563eb;
            border: 0
          }
        </style>
      </head>

      <body class="p-4">
        <div class="container">
          <div class="d-flex justify-content-between align-items-center mb-3">
            <h3 class="mb-0">Danh sách Video</h3>
            <a class="btn btn-primary" href="<c:url value='/admin/videos/add'/>">Thêm mới</a>
          </div>

          <form class="row g-2 mb-3" method="get" action="<c:url value='/admin/videos'/>">
            <div class="col-md-6">
              <input class="form-control" name="name" value="${param.name}" placeholder="Tìm theo tiêu đề..." />
            </div>
            <div class="col-auto"><button class="btn btn-outline-light">Tìm</button></div>
            <div class="col-auto"><a class="btn btn-outline-secondary" href="<c:url value='/admin/videos'/>">Xoá lọc</a>
            </div>
          </form>

          <c:if test="${not empty message}">
            <div class="alert alert-success">${message}</div>
          </c:if>

          <div class="card">
            <div class="card-body p-0">
              <table class="table table-hover align-middle mb-0">
                <thead>
                  <tr>
                    <th style="width:90px;">Mã</th>
                    <th style="width:100px;">Ảnh</th>
                    <th>Tiêu đề</th>
                    <th style="width:240px;" class="text-end">Thao tác</th>
                  </tr>
                </thead>
                <tbody>
                  <c:choose>
                    <c:when test="${not empty videos}">
                      <c:forEach items="${videos}" var="v">
                        <tr>
                          <td class="text-muted">#${v.videoId}</td>
                          <td>
                            <c:choose>
                              <c:when test="${not empty v.thumbnail}">
                                <img class="thumb" src="<c:url value='${v.thumbnail}'/>" alt="${v.title}" />
                              </c:when>
                              <c:otherwise>
                                <img class="thumb" src="https://placehold.co/128x80?text=No+Img" alt="No image" />
                              </c:otherwise>
                            </c:choose>
                          </td>
                          <td class="fw-semibold">${v.title}</td>
                          <td class="text-end">
                            <a class="btn btn-sm btn-outline-info me-1"
                              href="<c:url value='/admin/videos/view/${v.videoId}'/>">Xem</a>
                            <a class="btn btn-sm btn-outline-warning me-1"
                              href="<c:url value='/admin/videos/edit/${v.videoId}'/>">Sửa</a>
                            <a class="btn btn-sm btn-outline-danger"
                              href="<c:url value='/admin/videos/delete/${v.videoId}'/>"
                              onclick="return confirm('Xoá video #${v.videoId}?');">Xoá</a>
                          </td>
                        </tr>
                      </c:forEach>
                    </c:when>
                    <c:otherwise>
                      <tr>
                        <td colspan="4" class="text-center text-muted py-4">Không có dữ liệu</td>
                      </tr>
                    </c:otherwise>
                  </c:choose>
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </body>

      </html>