<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Thêm danh mục</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <jsp:include page="/includes/header.jsp" />
    <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <h3>Thêm danh mục</h3>
                <c:if test="${not empty error}">
                    <div class="alert alert-danger">${error}</div>
                </c:if>
                <form action="${pageContext.request.contextPath}/admin/category/add" method="post" enctype="multipart/form-data">
                    <div class="form-group">
                        <label>Tên danh mục:</label>
                        <input type="text" name="categoryName" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label>URL ảnh (nếu không upload):</label>
                        <input type="text" name="urlImage" class="form-control">
                    </div>
                    <div class="form-group">
                        <label>Upload ảnh đại diện</label>
                        <input type="file" name="icon" class="form-control-file" accept="image/*">
                    </div>
                    <div class="form-group">
                        <label>Trạng thái:</label>
                        <div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="status" id="status1" value="1" checked>
                                <label class="form-check-label" for="status1">Hoạt động</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="status" id="status0" value="0">
                                <label class="form-check-label" for="status0">Khóa</label>
                            </div>
                        </div>
                    </div>
                    <button type="submit" class="btn btn-primary">Thêm</button>
                    <a href="${pageContext.request.contextPath}/admin/category/list" class="btn btn-secondary">Hủy</a>
                </form>
            </div>
        </div>
    </div>
</body>
</html>
