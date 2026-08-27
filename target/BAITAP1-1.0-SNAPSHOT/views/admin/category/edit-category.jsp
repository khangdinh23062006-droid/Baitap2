<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sửa danh mục</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <jsp:include page="/includes/header.jsp" />
    <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <h3>Sửa danh mục:</h3>
                <c:if test="${not empty error}">
                    <div class="alert alert-danger">${error}</div>
                </c:if>
                <form action="${pageContext.request.contextPath}/admin/category/edit" method="post" enctype="multipart/form-data">
                    <input type="hidden" name="categoryId" value="${category.categoryId}">
                    <div class="form-group">
                        <label>Tên danh sách:</label>
                        <input type="text" name="categoryName" class="form-control" value="${category.categoryName}" required>
                    </div>
                    <div class="form-group">
                        <c:if test="${not empty category.images}">
                            <c:choose>
                                <c:when test="${category.images.startsWith('http://') or category.images.startsWith('https://')}">
                                    <img src="${category.images}" width="100px" class="mb-2"><br>
                                </c:when>
                                <c:otherwise>
                                    <img src="${pageContext.request.contextPath}/image?fname=${category.images}" width="100px" class="mb-2"><br>
                                </c:otherwise>
                            </c:choose>
                        </c:if>
                        <label>URL ảnh (nếu không upload):</label>
                        <input type="text" name="urlImage" class="form-control">
                        <label class="mt-2">Upload ảnh đại diện</label>
                        <input type="file" name="icon" class="form-control-file" accept="image/*">
                    </div>
                    <div class="form-group">
                        <label>Trạng thái:</label>
                        <div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="status" id="status1" value="1" ${category.status == 1 ? 'checked' : ''}>
                                <label class="form-check-label" for="status1">Hoạt động</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="status" id="status0" value="0" ${category.status == 0 ? 'checked' : ''}>
                                <label class="form-check-label" for="status0">Khóa</label>
                            </div>
                        </div>
                    </div>
                    <button type="submit" class="btn btn-primary">Edit</button>
                    <button type="reset" class="btn btn-secondary">Reset</button>
                    <a href="${pageContext.request.contextPath}/admin/category/list" class="btn btn-link">Quay lại</a>
                </form>
            </div>
        </div>
    </div>
</body>
</html>
