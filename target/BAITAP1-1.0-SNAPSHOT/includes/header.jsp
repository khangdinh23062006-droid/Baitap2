<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <a class="navbar-brand" href="${pageContext.request.contextPath}/home">My Store</a>
  <div class="collapse navbar-collapse">
    <ul class="navbar-nav mr-auto">
      <c:if test="${sessionScope.account != null && sessionScope.account.roleid == 1}">
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/home">Trang chủ Admin</a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/category/list">Quản lý danh mục</a>
          </li>
      </c:if>
    </ul>
    <ul class="navbar-nav ml-auto">
      <c:choose>
        <c:when test="${sessionScope.account != null}">
          <li class="nav-item">
            <span class="nav-link text-white">Xin chào, ${sessionScope.account.fullName}</span>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
          </li>
        </c:when>
        <c:otherwise>
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/login">Đăng nhập</a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/register">Đăng ký</a>
          </li>
        </c:otherwise>
      </c:choose>
    </ul>
  </div>
</nav>
