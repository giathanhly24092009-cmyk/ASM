<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="p-3 bg-warning text-dark d-flex justify-content-between align-items-center fw-bold shadow-sm">

    <div class="d-flex align-items-center gap-3">

        <span class="text-uppercase">
            <i class="fa-solid fa-film text-danger"></i>
            ONLINE ENTERTAINMENT
        </span>

        <a href="${pageContext.request.contextPath}/FavoriteServlet"
           class="btn btn-sm btn-dark text-white text-uppercase">
            <i class="fa-solid fa-heart"></i>
            My Favorites
        </a>

    </div>

    <div>

        <c:choose>

            <c:when test="${not empty sessionScope.currentUser}">

                <div class="dropdown">

                    <button class="btn btn-sm btn-light dropdown-toggle fw-bold"
                            type="button"
                            data-bs-toggle="dropdown"
                            aria-expanded="false">

                        <i class="fa-solid fa-user-circle"></i>
                        MY ACCOUNT (${sessionScope.currentUser.fullname})

                    </button>

                    <ul class="dropdown-menu dropdown-menu-end shadow">

                        <li>
                            <a class="dropdown-item small"
                               href="${pageContext.request.contextPath}/forgot-password">
                                <i class="fa-solid fa-key me-2"></i>
                                Quên mật khẩu
                            </a>
                        </li>

                        <li>
                            <a class="dropdown-item small"
                               href="${pageContext.request.contextPath}/change-password">
                                <i class="fa-solid fa-lock me-2"></i>
                                Đổi mật khẩu
                            </a>
                        </li>

                        <li>
                            <a class="dropdown-item small"
                               href="${pageContext.request.contextPath}/edit-profile">
                                <i class="fa-solid fa-user-pen me-2"></i>
                                Chỉnh sửa tài khoản
                            </a>
                        </li>

                        <li>
                            <hr class="dropdown-divider">
                        </li>

                        <li>
                            <a class="dropdown-item text-danger small"
                               href="${pageContext.request.contextPath}/AuthServlet?action=logout">
                                <i class="fa-solid fa-right-from-bracket me-2"></i>
                                Đăng xuất
                            </a>
                        </li>

                    </ul>

                </div>

            </c:when>

            <c:otherwise>

                <a href="${pageContext.request.contextPath}/AuthServlet?action=login"
                   class="btn btn-sm btn-dark">
                    <i class="fa-solid fa-right-to-bracket"></i>
                    Đăng nhập
                </a>

            </c:otherwise>

        </c:choose>

    </div>

</div>