<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8" />
  <title>${user != null && user.userId != null ? 'Chỉnh sửa người dùng' : 'Thêm người dùng'}</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
  <style>
    :root{ --brand:#6f42c1; }
    body { background:#f6f7fb; }
    .page-header { padding:24px 0; margin-bottom:16px; background:linear-gradient(90deg,#ede7f6,#fff); border-bottom:1px solid #e9ecef; }
    .card { border:0; box-shadow:0 10px 28px rgba(0,0,0,.06); border-radius:16px; }
    .required::after { content:" *"; color:#dc3545; }
    .img-thumb { max-width:160px; max-height:120px; object-fit:cover; border-radius:.75rem; border:1px solid #e9ecef; }
    .btn-outline-brand { border-color:var(--brand); color:var(--brand); }
    .btn-outline-brand:hover { background:var(--brand); color:#fff; }
  </style>
</head>
<body>
<header class="page-header">
  <div class="container d-flex align-items-center justify-content-between flex-wrap gap-2">
    <div>
      <h1 class="h4 mb-1 fw-semibold">
        <i class="fa-solid fa-user-plus me-2"></i>
        ${user != null && user.userId != null ? 'Chỉnh sửa người dùng' : 'Thêm người dùng'}
      </h1>
      <nav aria-label="breadcrumb">
        <ol class="breadcrumb mb-0">
          <li class="breadcrumb-item"><a href="<c:url value='/'/>">Trang chủ</a></li>
          <li class="breadcrumb-item"><a href="<c:url value='/admin/users'/>">Danh sách</a></li>
          <li class="breadcrumb-item active" aria-current="page">
            ${user != null && user.userId != null ? 'Chỉnh sửa' : 'Thêm mới'}
          </li>
        </ol>
      </nav>
    </div>
    <div>
      <a class="btn btn-outline-brand" href="<c:url value='/admin/users'/>">
        <i class="fa-solid fa-list-ul me-1"></i> Danh sách
      </a>
    </div>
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
        action="<c:url value='/admin/users/save'/>"
        method="post" enctype="multipart/form-data">
    <div class="col-12 col-lg-8">
      <div class="card">
        <div class="card-header">
          <strong>Thông tin người dùng</strong>
        </div>
        <div class="card-body">
          <!-- ID (ẩn / readonly khi edit) -->
          <input type="hidden" name="id" value="${user.userId}" />
          <div class="mb-3">
            <label class="form-label">Mã người dùng</label>
            <input type="text" class="form-control" value="${user.userId}" readonly />
          </div>

          <!-- User Name -->
          <div class="mb-3">
            <label for="userName" class="form-label required">Tên người dùng</label>
            <input type="text" class="form-control" id="userName" name="userName"
                   value="${user.userName}" placeholder="Nhập tên người dùng" required maxlength="255">
            <div class="invalid-feedback">Vui lòng nhập tên người dùng.</div>
          </div>

          <!-- Ảnh đại diện -->
          <div class="mb-3">
            <label class="form-label">Ảnh đại diện</label>
            <div class="d-flex align-items-center gap-3 flex-wrap">
              <c:if test="${not empty user && not empty user.images}">
                <img id="imgCurrent" class="img-thumb"
                     src="<c:url value='${user.images}'/>"
                     alt="Ảnh hiện tại">
              </c:if>

              <img id="imgPreview" class="img-thumb d-none" alt="Xem trước ảnh tải lên"/>

              <div class="flex-grow-1">
                <input class="form-control" type="file" id="imageFile" name="imageFile" accept="image/*">
                <div class="form-text">Chọn tệp ảnh (png/jpg/webp...). Không bắt buộc.</div>
              </div>
            </div>
          </div>
        </div>

        <div class="card-footer d-flex gap-2 justify-content-end">
          <a href="<c:url value='/admin/users/add'/>" class="btn btn-outline-secondary">
            <i class="fa-solid fa-file-circle-plus me-1"></i> Nhập mới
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
  // Validation Bootstrap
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

  // Preview ảnh mới chọn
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
</body>
</html>
