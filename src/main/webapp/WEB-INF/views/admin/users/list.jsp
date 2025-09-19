<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions"%>

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8" />
  <title>Danh sách người dùng</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />

  <style>
    :root{
      --brand:#6f42c1; /* indigo */
    }
    body { background:#f6f7fb; }
    .page-header {
      padding:24px 0; margin-bottom:16px;
      background:linear-gradient(90deg, #ede7f6, #ffffff);
      border-bottom:1px solid #e9ecef;
    }
    .badge-brand { background:var(--brand); }
    .card { border:0; box-shadow:0 10px 28px rgba(0,0,0,.06); border-radius:16px; }
    .table td, .table th { vertical-align:middle; }
    .search-wrap .form-control { padding-left:2.4rem; }
    .search-wrap .fa-magnifying-glass {
      position:absolute; left:.75rem; top:50%; transform:translateY(-50%); opacity:.6;
    }
    .avatar { width:56px; height:56px; object-fit:cover; border-radius:50%; border:2px solid #eee; background:#fff; }
    .btn-outline-brand { border-color:var(--brand); color:var(--brand); }
    .btn-outline-brand:hover { background:var(--brand); color:#fff; }
  </style>
</head>
<body>

<header class="page-header">
  <div class="container d-flex align-items-center justify-content-between flex-wrap gap-2">
    <div>
      <h1 class="h4 mb-1 fw-semibold">
        <i class="fa-solid fa-user-group me-2"></i>Người dùng
      </h1>
      <p class="text-muted mb-0">Quản lý người dùng trong hệ thống</p>
    </div>
    <div class="d-flex align-items-center gap-2">
      <span class="badge badge-brand">
        Tổng: <strong><c:out value="${fn:length(users)}" default="0"/></strong>
      </span>
      <a href="<c:url value='/admin/users/add'/>" class="btn btn-outline-brand">
        <i class="fa-solid fa-plus me-1"></i> Thêm mới
      </a>
    </div>
  </div>
</header>

<main class="container pb-5">

  <!-- Thông báo -->
  <c:if test="${not empty message}">
    <div class="alert alert-success d-flex align-items-center" role="alert">
      <i class="fa-regular fa-circle-check me-2"></i>
      <div>${message}</div>
    </div>
  </c:if>

  <!-- Tìm kiếm -->
  <form class="row g-2 align-items-center mb-3" method="get" action="<c:url value='/admin/users'/>">
    <div class="col-12 col-md-6">
      <div class="position-relative search-wrap">
        <i class="fa-solid fa-magnifying-glass"></i>
        <input type="text" name="name" value="${param.name}" class="form-control"
               placeholder="Tìm theo tên người dùng...">
      </div>
    </div>
    <div class="col-auto">
      <button class="btn btn-outline-secondary" type="submit">Tìm kiếm</button>
    </div>
    <div class="col-auto">
      <a class="btn btn-outline-dark" href="<c:url value='/admin/users'/>">Làm mới</a>
    </div>
  </form>

  <div class="card">
    <div class="card-header d-flex align-items-center justify-content-between">
      <span class="fw-semibold"><i class="fa-regular fa-rectangle-list me-2"></i>Danh sách người dùng</span>
    </div>

    <div class="card-body p-0">
      <div class="table-responsive">
        <table class="table table-hover align-middle mb-0">
          <thead class="table-light">
            <tr>
              <th style="width:100px;">Mã</th>
              <th style="width:100px;">Ảnh</th>
              <th>Tên người dùng</th>
              <th style="width:220px;" class="text-end">Thao tác</th>
            </tr>
          </thead>
          <tbody>
          <c:choose>
            <c:when test="${not empty users}">
              <c:forEach items="${users}" var="user">
                <tr>
                  <td class="text-muted">#${user.userId}</td>
                  <td>
                    <c:choose>
                      <c:when test="${not empty user.images}">
                        <c:choose>
                          <c:when test="${fn:startsWith(user.images, 'http')}">
                            <img class="avatar" src="${user.images}" alt="${user.userName}" />
                          </c:when>
                          <c:otherwise>
                            <img class="avatar" src="<c:url value='${user.images}'/>" alt="${user.userName}" />
                          </c:otherwise>
                        </c:choose>
                      </c:when>
                      <c:otherwise>
                        <img class="avatar" src="https://placehold.co/112x112?text=User" alt="No image" />
                      </c:otherwise>
                    </c:choose>
                  </td>
                  <td class="fw-medium">${user.userName}</td>
                  <td class="text-end">
                    <a class="btn btn-sm btn-outline-info me-1"
                       href="<c:url value='/admin/users/view/${user.userId}'/>"
                       title="Xem chi tiết">
                      <i class="fa-regular fa-eye"></i>
                    </a>
                    <a class="btn btn-sm btn-outline-warning me-1"
                       href="<c:url value='/admin/users/edit/${user.userId}'/>"
                       title="Chỉnh sửa">
                      <i class="fa-solid fa-pen-to-square"></i>
                    </a>
                    <a class="btn btn-sm btn-outline-danger"
                       href="<c:url value='/admin/users/delete/${user.userId}'/>"
                       onclick="return confirm('Xoá người dùng #${user.userId}?');">
                      <i class="fa-solid fa-trash"></i>
                    </a>
                  </td>
                </tr>
              </c:forEach>
            </c:when>
            <c:otherwise>
              <tr>
                <td colspan="4" class="text-center py-4 text-muted">
                  <i class="fa-regular fa-face-meh-blank me-1"></i> Không có dữ liệu.
                </td>
              </tr>
            </c:otherwise>
          </c:choose>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
