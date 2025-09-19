<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8" />
  <title>Chi tiết người dùng</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
  <style>
    :root{ --brand:#6f42c1; }
    body { background:#f6f7fb; }
    .page-header { padding:24px 0; margin-bottom:16px; background:linear-gradient(90deg,#ede7f6,#fff); border-bottom:1px solid #e9ecef; }
    .card { border:0; box-shadow:0 10px 28px rgba(0,0,0,.06); border-radius:16px; }
    .avatar-lg { width:140px; height:140px; object-fit:cover; border-radius:50%; border:3px solid #eee; background:#fff; }
    .btn-outline-brand { border-color:var(--brand); color:var(--brand); }
    .btn-outline-brand:hover { background:var(--brand); color:#fff; }
  </style>
</head>
<body>
<header class="page-header">
  <div class="container d-flex align-items-center justify-content-between flex-wrap gap-2">
    <div>
      <h1 class="h4 mb-1 fw-semibold">
        <i class="fa-regular fa-id-card me-2"></i>Chi tiết người dùng
      </h1>
      <nav aria-label="breadcrumb">
        <ol class="breadcrumb mb-0">
          <li class="breadcrumb-item"><a href="<c:url value='/'/>">Trang chủ</a></li>
          <li class="breadcrumb-item"><a href="<c:url value='/admin/users'/>">Danh sách</a></li>
          <li class="breadcrumb-item active" aria-current="page">Chi tiết</li>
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
  <div class="card">
    <div class="card-body">
      <div class="d-flex align-items-center gap-4 flex-wrap">
        <div>
          <c:choose>
            <c:when test="${not empty user.images}">
              <img class="avatar-lg" src="<c:url value='${user.images}'/>" alt="${user.userName}" />
            </c:when>
            <c:otherwise>
              <img class="avatar-lg" src="https://placehold.co/200x200?text=User" alt="No image" />
            </c:otherwise>
          </c:choose>
        </div>
        <div class="flex-grow-1">
          <h2 class="h4 mb-2">${user.userName}</h2>
          <ul class="list-unstyled mb-0 text-muted">
            <li><strong>Mã người dùng:</strong> #${user.userId}</li>
            <li><strong>Ảnh:</strong> <span class="text-break">${user.images}</span></li>
          </ul>
        </div>
        <div class="ms-auto d-flex gap-2">
          <a class="btn btn-outline-warning"
             href="<c:url value='/admin/users/edit/${user.userId}'/>">
            <i class="fa-solid fa-pen-to-square me-1"></i> Sửa
          </a>
          <a class="btn btn-outline-danger"
             href="<c:url value='/admin/users/delete/${user.userId}'/>"
             onclick="return confirm('Xoá người dùng #${user.userId}?');">
            <i class="fa-solid fa-trash me-1"></i> Xoá
          </a>
        </div>
      </div>
    </div>
  </div>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
