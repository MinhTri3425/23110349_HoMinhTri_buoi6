<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

      <!DOCTYPE html>
      <html lang="vi">

      <head>
        <meta charset="UTF-8" />
        <title>Danh sách danh mục</title>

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

          .table td,
          .table th {
            vertical-align: middle;
          }

          .cat-thumb {
            width: 56px;
            height: 56px;
            object-fit: cover;
            border-radius: 12px;
            border: 1px solid #eee;
            background: #fff;
          }

          .search-wrap .form-control {
            padding-left: 2.4rem;
          }

          .search-wrap .fa-magnifying-glass {
            position: absolute;
            left: .75rem;
            top: 50%;
            transform: translateY(-50%);
            opacity: .6;
          }
        </style>
      </head>

      <body>

        <header class="page-header rounded-3 shadow-sm border bg-body p-3 p-md-4">
          <div class="container d-flex align-items-center justify-content-between flex-wrap gap-3">
            <!-- Left: Title + subtitle -->
            <div class="d-flex align-items-start gap-3 flex-wrap">
              <span
                class="d-inline-flex align-items-center justify-content-center rounded-2 bg-primary-subtle text-primary p-2">
                <i class="fa-solid fa-layer-group fs-5"></i>
              </span>
              <div>
                <h1 class="h4 mb-1 fw-semibold">Danh mục</h1>
                <p class="text-muted mb-0 small">Quản lý danh mục</p>
              </div>
            </div>

            <!-- Right: Count + action -->
            <div class="d-flex align-items-center gap-2 flex-wrap">
              <span class="badge text-bg-primary d-inline-flex align-items-center gap-2 py-2 px-3 rounded-2">
                <i class="fa-solid fa-database"></i>
                <span>Tổng: <strong>
                    <c:out value="${fn:length(categories)}" default="0" />
                  </strong></span>
              </span>
              <a href="<c:url value='/admin/categories/add'/>" class="btn btn-primary d-inline-flex align-items-center">
                <i class="fa-solid fa-plus me-2"></i>Thêm mới
              </a>
            </div>
          </div>

          <!-- Divider nhẹ -->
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

          <!-- Tìm kiếm ngay trên trang -->
          <form class="row g-2 align-items-center mb-3" method="get" action="<c:url value='/admin/categories'/>">
            <div class="col-12 col-md-6 position-relative search-wrap">
              <i class="fa-solid fa-magnifying-glass"></i>
              <input type="text" name="name" value="${param.name}" class="form-control"
                placeholder="Tìm theo tên danh mục...">
            </div>
            <div class="col-auto">
              <button class="btn btn-outline-secondary" type="submit">Tìm kiếm</button>
            </div>
            <div class="col-auto">
              <a class="btn btn-outline-dark" href="<c:url value='/admin/categories'/>">Làm mới</a>
            </div>
          </form>

          <c:if test="${not empty param.name}">
            <div class="alert alert-info py-2">Đang lọc theo: <strong>
                <c:out value="${param.name}" />
              </strong></div>
          </c:if>

          <div class="card">
            <div class="card-header d-flex align-items-center justify-content-between">
              <span class="fw-semibold"><i class="fa-regular fa-rectangle-list me-2"></i>Danh sách danh mục</span>
            </div>

            <div class="card-body p-0">
              <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                  <thead class="table-light">
                    <tr>
                      <th style="width:100px;">Mã</th>
                      <th style="width:100px;">Hình</th>
                      <th>Tên danh mục</th>
                      <th style="width:200px;" class="text-end">Thao tác</th>
                    </tr>
                  </thead>
                  <tbody>
                    <c:choose>
                      <c:when test="${not empty categories}">
                        <c:forEach items="${categories}" var="category">
                          <tr>
                            <td class="text-muted">#${category.id}</td>
                            <td>
                              <c:choose>
                                <c:when test="${not empty category.images}">
                                  <c:choose>
                                    <c:when test="${fn:startsWith(category.images, 'http')}">
                                      <img class="cat-thumb" src="${category.images}" alt="${category.categoryName}" />
                                    </c:when>
                                    <c:otherwise>
                                      <img class="cat-thumb" src="<c:url value='${category.images}'/>"
                                        alt="${category.categoryName}" />
                                    </c:otherwise>
                                  </c:choose>
                                </c:when>
                                <c:otherwise>
                                  <img class="cat-thumb" src="https://placehold.co/112x112?text=No+Img"
                                    alt="No image" />
                                </c:otherwise>
                              </c:choose>
                            </td>
                            <td class="fw-medium">${category.categoryName}</td>
                            <td class="text-end">
                              <a class="btn btn-sm btn-outline-info me-1"
                                href="<c:url value='/admin/categories/view/${category.id}'/>">
                                <i class="fa-regular fa-eye"></i>
                              </a>
                              <a class="btn btn-sm btn-outline-warning me-1"
                                href="<c:url value='/admin/categories/edit/${category.id}'/>">
                                <i class="fa-solid fa-pen-to-square"></i>
                              </a>
                              <a class="btn btn-sm btn-outline-danger"
                                href="<c:url value='/admin/categories/delete/${category.id}'/>"
                                onclick="return confirm('Xoá danh mục #${category.id}?');">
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
        <footer class="bg-light border-top py-3 mt-4">
          <div class="container text-center small text-muted">
            &copy; 2025 - Quản lý danh mục. All rights reserved.
          </div>
        </footer>
      </body>

      </html>