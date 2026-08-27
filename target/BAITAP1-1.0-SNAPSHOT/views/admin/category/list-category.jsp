<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Quản lý danh mục</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
    <jsp:include page="/includes/header.jsp" />
    <div class="container mt-4">
        <h3>Quản lý danh mục</h3>
        
        <div class="d-flex justify-content-between mb-3">
            <a href="${pageContext.request.contextPath}/admin/category/add" class="btn btn-success">Thêm danh mục</a>
            <form action="${pageContext.request.contextPath}/admin/category/list" method="get" class="form-inline">
                <input type="text" name="keyword" value="${keyword}" class="form-control mr-2" placeholder="Tìm kiếm...">
                <button type="submit" class="btn btn-primary">Search</button>
            </form>
        </div>
        
        <table class="table table-bordered table-striped">
            <thead>
                <tr>
                    <th>STT</th>
                    <th>Hình ảnh</th>
                    <th>Tên danh mục</th>
                    <th>Trạng thái</th>
                    <th>Hành động</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${cateList}" var="cate" varStatus="STT">
                    <tr>
                        <td>${STT.index + 1 + (currentPage - 1) * 5}</td>
                        <td>
                            <c:if test="${not empty cate.images}">
                                <c:choose>
                                    <c:when test="${cate.images.startsWith('http://') or cate.images.startsWith('https://')}">
                                        <img src="${cate.images}" width="100px" alt="${cate.categoryName}">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${pageContext.request.contextPath}/image?fname=${cate.images}" width="100px" alt="${cate.categoryName}">
                                    </c:otherwise>
                                </c:choose>
                            </c:if>
                        </td>
                        <td>${cate.categoryName}</td>
                        <td>
                            <c:if test="${cate.status == 1}"><span class="badge badge-success">Hoạt động</span></c:if>
                            <c:if test="${cate.status == 0}"><span class="badge badge-secondary">Khóa</span></c:if>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/admin/category/edit?id=${cate.categoryId}" class="btn btn-sm btn-primary">Sửa</a>
                            <a href="${pageContext.request.contextPath}/admin/category/delete?id=${cate.categoryId}" class="btn btn-sm btn-danger" onclick="return confirm('Bạn có chắc xóa?')">Xóa</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
        
        <!-- Pagination -->
        <c:if test="${totalPages > 1}">
            <nav aria-label="Page navigation">
              <ul class="pagination justify-content-center">
                <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                  <a class="page-link" href="${pageContext.request.contextPath}/admin/category/list?page=${currentPage - 1}${not empty keyword ? '&keyword='.concat(keyword) : ''}">Previous</a>
                </li>
                <c:forEach begin="1" end="${totalPages}" var="i">
                    <li class="page-item ${currentPage == i ? 'active' : ''}">
                        <a class="page-link" href="${pageContext.request.contextPath}/admin/category/list?page=${i}${not empty keyword ? '&keyword='.concat(keyword) : ''}">${i}</a>
                    </li>
                </c:forEach>
                <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                  <a class="page-link" href="${pageContext.request.contextPath}/admin/category/list?page=${currentPage + 1}${not empty keyword ? '&keyword='.concat(keyword) : ''}">Next</a>
                </li>
              </ul>
            </nav>
        </c:if>
    </div>
</body>
</html>
