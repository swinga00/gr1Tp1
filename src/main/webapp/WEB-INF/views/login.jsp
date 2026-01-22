<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<c:set var="language" value="${not empty param.language ? param.language : not empty language ? language : pageContext.request.locale}" scope="session" />
<fmt:setLocale value="${language}" />
<fmt:setBundle basename="messages" />

<!DOCTYPE html>
<html lang="${language}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><fmt:message key="login.title" /></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container">
        <div class="row justify-content-center mt-5">
            <div class="col-md-6 col-lg-4">
                <div class="card shadow">
                    <div class="card-body">
                        <h3 class="card-title text-center mb-4"><fmt:message key="login.title" /></h3>
                        
                        <div class="mb-3">
                            <label class="form-label">Language / Langue:</label>
                            <select class="form-select" onchange="location.href='?language=' + this.value;">
                                <option value="en" ${language == 'en' ? 'selected' : ''}>English</option>
                                <option value="fr" ${language == 'fr' ? 'selected' : ''}>Français</option>
                            </select>
                        </div>
                        
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger" role="alert">
                                <fmt:message key="login.error.${error}" />
                            </div>
                        </c:if>
                        
                        <form method="post" action="${pageContext.request.contextPath}/login">
                            <div class="mb-3">
                                <label for="login" class="form-label"><fmt:message key="login.email" /></label>
                                <input type="email" class="form-control" id="login" name="login" required>
                            </div>
                            
                            <div class="mb-3">
                                <label for="password" class="form-label"><fmt:message key="login.password" /></label>
                                <input type="password" class="form-control" id="password" name="password" required>
                            </div>
                            
                            <div class="d-grid">
                                <button type="submit" class="btn btn-primary"><fmt:message key="login.submit" /></button>
                            </div>
                        </form>
                        
                        <div class="mt-3 text-muted small">
                            <p>Demo accounts:</p>
                            <p>Admin: admin@isga.ma / admin123</p>
                            <p>Visiteur: visiteur@isga.ma / visiteur123</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>