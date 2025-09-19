<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

      <jsp:useBean id="now" class="java.util.Date" />

      <!DOCTYPE html>
      <html lang="vi">

      <head>
        <meta charset="UTF-8" />
        <title>${category != null && category.id != null ? 'Chỉnh sửa' : 'Thêm mới'} danh mục</title>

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

          .card-header {
            background: #fff;
            border-bottom: 1px solid #f1f3f5;
          }

          .required::after {
            content: " *";
            color: #dc3545;
          }

          .img-thumb {
            max-width: 160px;
            max-height: 120px;
            object-fit: cover;
            border-radius: .5rem;
            border: 1px solid #e9ecef;
          }
        </style>
      </head>

      <body>

        <header class="page-header rounded-3 shadow-sm border bg-body p-3 p-md-4">
          <div class="container d-flex align-items-center justify-content-between flex-wrap gap-3">
            <!-- Left: Title + Breadcrumb -->
            <div class="d-flex align-items-start gap-3 flex-wrap">
              <div
                class="d-inline-flex align-items-center justify-content-center rounded-2 bg-primary-subtle text-primary p-2">
                <i class="fa-solid fa-layer-group fs-5"></i>
              </div>
              <div>
                <h1 class="h4 mb-1 fw-semibold">Danh mục</h1>
                <nav aria-label="breadcrumb">
                  <ol class="breadcrumb mb-0 small">
                    <li class="breadcrumb-item">
                      <a class="text-decoration-none" href="<c:url value='/'/>">Trang chủ</a>
                    </li>
                    <li class="breadcrumb-item">
                      <a class="text-decoration-none" href="<c:url value='/admin/categories'/>">Danh sách</a>
                    </li>
                    <li class="breadcrumb-item active" aria-current="page">
                      ${category != null && category.id != null ? 'Chỉnh sửa' : 'Thêm mới'}
                    </li>
                  </ol>
                </nav>
              </div>
            </div>

            <!-- Right: Time -->
            <div class="d-flex align-items-center gap-2 text-muted small">
              <span
                class="d-inline-flex align-items-center justify-content-center rounded-2 bg-body-secondary px-2 py-1">
                <i class="fa-regular fa-clock me-2"></i>
                <span class="fw-medium">
                  <fmt:formatDate value="${now}" pattern="HH:mm:ss dd/MM/yyyy" />
                </span>
              </span>
            </div>
          </div>

          <!-- Subtle divider -->
          <div class="container">
            <hr class="mt-3 mb-0 opacity-25">
          </div>
        </header>


        <main class="container pb-5">
          <c:if test="${not empty message}">
            <div class="alert alert-success d-flex align-items-center" role="alert">
              <i class="fa-regular fa-circle-check me-2"></i>
              <div>${message}</div>
            </div>
          </c:if>

          <form class="row justify-content-center needs-validation" novalidate
            action="<c:url value='/admin/categories/save'/>" method="post" enctype="multipart/form-data">
            <div class="col-12 col-lg-8">
              <div class="card">
                <div class="card-header d-flex align-items-center justify-content-between">
                  <h2 class="h5 mb-0">
                    <i class="fa-solid fa-plus me-2 text-primary"></i>
                    ${category != null && category.id != null ? 'Chỉnh sửa danh mục' : 'Thêm danh mục mới'}
                  </h2>
                </div>

                <div class="card-body">
                  <!-- id ẩn để cập nhật -->
                  <input type="hidden" name="id" value="${category.id}" />

                  <!-- Hiển thị id (readonly) -->
                  <div class="mb-3">
                    <label class="form-label">Mã danh mục</label>
                    <input type="text" class="form-control" value="${category.id}" readonly>
                  </div>

                  <div class="mb-3">
                    <label for="categoryName" class="form-label required">Tên danh mục</label>
                    <input type="text" class="form-control" id="categoryName" name="categoryName"
                      value="${category.categoryName}" placeholder="Nhập tên danh mục" required maxlength="255">
                    <div class="invalid-feedback">Vui lòng nhập tên danh mục.</div>
                  </div>

                  <div class="mb-3">
                    <label class="form-label">Ảnh danh mục</label>
                    <div class="d-flex align-items-center gap-3 flex-wrap">
                      <c:if test="${not empty category && not empty category.images}">
                        <img id="imgCurrent" class="img-thumb" src="<c:url value='${category.images}'/>"
                          alt="Ảnh hiện tại">
                      </c:if>

                      <img id="imgPreview" class="img-thumb d-none" alt="Xem trước ảnh tải lên" />
                      <div class="flex-grow-1">
                        <input class="form-control" type="file" id="imageFile" name="imageFile" accept="image/*">
                        <div class="form-text">Chọn ảnh (tuỳ chọn). Ảnh mới sẽ thay ảnh cũ.</div>
                      </div>
                    </div>
                  </div>
                </div>

                <div class="card-footer d-flex gap-2 justify-content-end">
                  <a class="btn btn-outline-secondary" href="<c:url value='/admin/categories/add'/>">
                    <i class="fa-solid fa-file-circle-plus me-1"></i> Nhập mới
                  </a>
                  <a class="btn btn-outline-dark" href="<c:url value='/admin/categories'/>">
                    <i class="fa-solid fa-list me-1"></i> Danh sách
                  </a>
                  <button class="btn btn-primary" type="submit">
                    <i class="fa-solid fa-floppy-disk me-1"></i> Lưu
                  </button>
                </div>
              </div>
            </div>
          </form>
        </main>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
        <script>
          (() => {
            'use strict';
            const forms = document.querySelectorAll('.needs-validation');
            Array.from(forms).forEach(form => {
              form.addEventListener('submit', e => {
                if (!form.checkValidity()) { e.preventDefault(); e.stopPropagation(); }
                form.classList.add('was-validated');
              }, false);
            });
          })();

          const input = document.getElementById('imageFile');
          const preview = document.getElementById('imgPreview');
          input?.addEventListener('change', () => {
            const file = input.files && input.files[0];
            if (file) {
              preview.src = URL.createObjectURL(file);
              preview.classList.remove('d-none');
            } else {
              preview.classList.add('d-none');
              preview.removeAttribute('src');
            }
          });
        </script>
        <footer class="bg-light border-top py-3 mt-4">
          <div class="container text-center small text-muted">
            &copy; 2025 - Quản lý danh mục. All rights reserved.
          </div>
        </footer>

      </body>

      </html>