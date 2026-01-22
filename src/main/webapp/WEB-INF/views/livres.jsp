<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<fmt:setLocale value="${sessionScope.language}" />
<fmt:setBundle basename="messages" />

<!DOCTYPE html>
<html lang="${sessionScope.language}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><fmt:message key="books.title" /></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="#"><fmt:message key="books.title" /></a>
            <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3"><fmt:message key="nav.welcome" />, ${sessionScope.user.login}</span>
                <a class="nav-link" href="${pageContext.request.contextPath}/livres"><fmt:message key="nav.books" /></a>
                <c:if test="${sessionScope.user.admin}">
                    <a class="nav-link" href="${pageContext.request.contextPath}/auteurs"><fmt:message key="nav.authors" /></a>
                </c:if>
                <a class="nav-link" href="${pageContext.request.contextPath}/logout"><fmt:message key="nav.logout" /></a>
            </div>
        </div>
    </nav>
    
    <div class="container mt-4">
        <h2><fmt:message key="books.title" /></h2>
        
        <!-- Search Form -->
        <div class="card mb-4">
            <div class="card-body">
                <form method="get" action="${pageContext.request.contextPath}/livres" class="row g-3">
                    <div class="col-md-4">
                        <label for="searchType" class="form-label"><fmt:message key="books.search.type" /></label>
                        <select class="form-select" id="searchType" name="searchType">
                            <option value="titre"><fmt:message key="books.search.by_title" /></option>
                            <option value="auteur"><fmt:message key="books.search.by_author" /></option>
                            <option value="date"><fmt:message key="books.search.by_date" /></option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label for="searchValue" class="form-label"><fmt:message key="books.search.value" /></label>
                        <input type="text" class="form-control" id="searchValue" name="searchValue">
                    </div>
                    <div class="col-md-2 d-flex align-items-end">
                        <button type="submit" class="btn btn-primary w-100"><fmt:message key="books.search" /></button>
                    </div>
                </form>
            </div>
        </div>
        
        <!-- Add Book Button (Admin only) -->
        <c:if test="${sessionScope.user.admin}">
            <button class="btn btn-success mb-3" data-bs-toggle="modal" data-bs-target="#addBookModal">
                <fmt:message key="books.add" />
            </button>
        </c:if>
        
        <!-- Books Table -->
        <div class="table-responsive">
            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th><fmt:message key="books.isbn" /></th>
                        <th><fmt:message key="books.book_title" /></th>
                        <th><fmt:message key="books.description" /></th>
                        <th><fmt:message key="books.edition_date" /></th>
                        <th><fmt:message key="books.publisher" /></th>
                        <th><fmt:message key="books.author" /></th>
                        <c:if test="${sessionScope.user.admin}">
                            <th><fmt:message key="books.actions" /></th>
                        </c:if>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${not empty livres}">
                            <c:forEach var="livre" items="${livres}">
                                <tr>
                                    <td>${livre.isbn}</td>
                                    <td>${livre.titre}</td>
                                    <td>${livre.description}</td>
                                    <td><fmt:formatDate value="${livre.dateEdition}" pattern="yyyy-MM-dd" /></td>
                                    <td>${livre.editeur}</td>
                                    <td>${livre.auteur.nomComplet}</td>
                                    <c:if test="${sessionScope.user.admin}">
                                        <td>
                                            <button class="btn btn-sm btn-warning" onclick="editBook(${livre.isbn}, '${livre.titre}', '${livre.description}', '<fmt:formatDate value="${livre.dateEdition}" pattern="yyyy-MM-dd" />', '${livre.editeur}', ${livre.matricule})">
                                                <fmt:message key="books.edit" />
                                            </button>
                                            <form method="post" action="${pageContext.request.contextPath}/livres" style="display:inline;">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="isbn" value="${livre.isbn}">
                                                <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('<fmt:message key="common.confirm_delete" />')">
                                                    <fmt:message key="books.delete" />
                                                </button>
                                            </form>
                                        </td>
                                    </c:if>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="7" class="text-center"><fmt:message key="books.no_books" /></td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </div>
    
    <!-- Add Book Modal -->
    <c:if test="${sessionScope.user.admin}">
        <div class="modal fade" id="addBookModal" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <form method="post" action="${pageContext.request.contextPath}/livres">
                        <div class="modal-header">
                            <h5 class="modal-title"><fmt:message key="books.add" /></h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <input type="hidden" name="action" value="add">
                            <div class="mb-3">
                                <label for="titre" class="form-label"><fmt:message key="books.book_title" /></label>
                                <input type="text" class="form-control" id="titre" name="titre" required>
                            </div>
                            <div class="mb-3">
                                <label for="description" class="form-label"><fmt:message key="books.description" /></label>
                                <textarea class="form-control" id="description" name="description" rows="3"></textarea>
                            </div>
                            <div class="mb-3">
                                <label for="dateEdition" class="form-label"><fmt:message key="books.edition_date" /></label>
                                <input type="date" class="form-control" id="dateEdition" name="dateEdition" required>
                            </div>
                            <div class="mb-3">
                                <label for="editeur" class="form-label"><fmt:message key="books.publisher" /></label>
                                <select class="form-select" id="editeur" name="editeur" required>
                                    <option value="ENI">ENI</option>
                                    <option value="DUNOD">DUNOD</option>
                                    <option value="FIRST">FIRST</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label for="matricule" class="form-label"><fmt:message key="books.author" /></label>
                                <select class="form-select" id="matricule" name="matricule" required>
                                    <c:forEach var="auteur" items="${auteurs}">
                                        <option value="${auteur.matricule}">${auteur.nomComplet}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal"><fmt:message key="common.cancel" /></button>
                            <button type="submit" class="btn btn-primary"><fmt:message key="common.save" /></button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        
        <!-- Edit Book Modal -->
        <div class="modal fade" id="editBookModal" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <form method="post" action="${pageContext.request.contextPath}/livres">
                        <div class="modal-header">
                            <h5 class="modal-title"><fmt:message key="books.edit" /></h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" id="editIsbn" name="isbn">
                            <div class="mb-3">
                                <label for="editTitre" class="form-label"><fmt:message key="books.book_title" /></label>
                                <input type="text" class="form-control" id="editTitre" name="titre" required>
                            </div>
                            <div class="mb-3">
                                <label for="editDescription" class="form-label"><fmt:message key="books.description" /></label>
                                <textarea class="form-control" id="editDescription" name="description" rows="3"></textarea>
                            </div>
                            <div class="mb-3">
                                <label for="editDateEdition" class="form-label"><fmt:message key="books.edition_date" /></label>
                                <input type="date" class="form-control" id="editDateEdition" name="dateEdition" required>
                            </div>
                            <div class="mb-3">
                                <label for="editEditeur" class="form-label"><fmt:message key="books.publisher" /></label>
                                <select class="form-select" id="editEditeur" name="editeur" required>
                                    <option value="ENI">ENI</option>
                                    <option value="DUNOD">DUNOD</option>
                                    <option value="FIRST">FIRST</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label for="editMatricule" class="form-label"><fmt:message key="books.author" /></label>
                                <select class="form-select" id="editMatricule" name="matricule" required>
                                    <c:forEach var="auteur" items="${auteurs}">
                                        <option value="${auteur.matricule}">${auteur.nomComplet}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal"><fmt:message key="common.cancel" /></button>
                            <button type="submit" class="btn btn-primary"><fmt:message key="common.save" /></button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </c:if>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function editBook(isbn, titre, description, dateEdition, editeur, matricule) {
            document.getElementById('editIsbn').value = isbn;
            document.getElementById('editTitre').value = titre;
            document.getElementById('editDescription').value = description;
            document.getElementById('editDateEdition').value = dateEdition;
            document.getElementById('editEditeur').value = editeur;
            document.getElementById('editMatricule').value = matricule;
            new bootstrap.Modal(document.getElementById('editBookModal')).show();
        }
    </script>
</body>
</html>