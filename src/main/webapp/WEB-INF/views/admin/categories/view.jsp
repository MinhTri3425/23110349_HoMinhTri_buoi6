<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib prefix="c" uri="jakarta.tags.core" %>

    <!DOCTYPE html>
    <html lang="vi">

    <head>
      <meta charset="UTF-8" />
      <title>Chi tiết danh mục #${category.id}</title>

      <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
      <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />

      <style>
        body {
          background: #f6f7fb;
        }

        .page-header {
          padding: 24px 0;
          margin-bottom: 16px;
          background: linear-gradient(90deg, #f0f4ff, #fff);
          border-bottom: 1px solid #e9ecef;
        }

        .card {
          border: 0;
          box-shadow: 0 8px 24px rgba(0, 0, 0, .05);
        }

        .img-large {
          width: 240px;
          height: 180px;
          object-fit: cover;
          border-radius: 12px;
          border: 1px solid #eee;
          background: #fff;
        }
      </style>
    </head>

    <body>

      <header class="page-header rounded-3 shadow-sm border bg-body p-3 p-md-4">
        <div class="container d-flex align-items-center justify-content-between flex-wrap gap-3">

          <!-- Left: Title + breadcrumb -->
          <div class="d-flex align-items-start gap-3 flex-wrap">
            <div
              class="d-inline-flex align-items-center justify-content-center rounded-2 bg-primary-subtle text-primary p-2">
              <i class="fa-solid fa-layer-group fs-5"></i>
            </div>
            <div>
              <h1 class="h4 mb-1 fw-semibold">Chi tiết danh mục</h1>
              <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-0 small">
                  <li class="breadcrumb-item">
                    <a class="text-decoration-none" href="<c:url value='/'/>">Trang chủ</a>
                  </li>
                  <li class="breadcrumb-item">
                    <a class="text-decoration-none" href="<c:url value='/admin/categories'/>">Danh sách</a>
                  </li>
                  <li class="breadcrumb-item active text-primary" aria-current="page">
                    #${category.id}
                  </li>
                </ol>
              </nav>
            </div>
          </div>

          <!-- Right: Action buttons -->
          <div class="d-flex flex-wrap gap-2">
            <a class="btn btn-outline-warning d-flex align-items-center"
              href="<c:url value='/admin/categories/edit/${category.id}'/>">
              <i class="fa-solid fa-pen-to-square me-2"></i> Sửa
            </a>
            <a class="btn btn-outline-dark d-flex align-items-center" href="<c:url value='/admin/categories'/>">
              <i class="fa-solid fa-list me-2"></i> Danh sách
            </a>
          </div>
        </div>

        <!-- Divider nhẹ bên dưới header -->
        <div class="container">
          <hr class="mt-3 mb-0 opacity-25">
        </div>
      </header>


      <main class="container pb-5">
        <div class="card">
          <div class="card-body">
            <div class="row g-4 align-items-center">
              <div class="col-auto">
                <c:choose>
                  <c:when test="${not empty category.images}">
                    <img class="img-large" src="<c:url value='${category.images}'/>" alt="${category.categoryName}">
                  </c:when>
                  <c:otherwise>
                    <img class="img-large" src="https://placehold.co/480x360?text=No+Img" alt="No image">
                  </c:otherwise>
                </c:choose>
              </div>
              <div class="col">
                <dl class="row mb-0">
                  <dt class="col-sm-3">Mã</dt>
                  <dd class="col-sm-9">#${category.id}</dd>

                  <dt class="col-sm-3">Tên danh mục</dt>
                  <dd class="col-sm-9">${category.categoryName}</dd>

                  <dt class="col-sm-3">Ảnh</dt>
                  <dd class="col-sm-9">
                    <c:out value='${category.images}' default='(trống)' />
                  </dd>
                </dl>
              </div>
            </div>
          </div>
        </div>
      </main>

      <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
      <footer class="bg-light border-top py-3 mt-4">
        <div class="container text-center small text-muted">
          &copy; 2025 - Quản lý danh mục. All rights reserved.
        </div>
      </footer>
    </body>

    </html>