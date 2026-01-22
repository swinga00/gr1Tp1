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
    <title><fmt:message key="authors.title" /></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="#"><fmt:message key="authors.title" /></a>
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
        <h2><fmt:message key="authors.title" /></h2>
        
        <!-- Add Author Button -->
        <button class="btn btn-success mb-3" data-bs-toggle="modal" data-bs-target="#addAuthorModal">
            <fmt:message key="authors.add" />
        </button>
        
        <!-- Authors Table -->
        <div class="table-responsive">
            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th><fmt:message key="authors.matricule" /></th>
                        <th><fmt:message key="authors.lastname" /></th>
                        <th><fmt:message key="authors.firstname" /></th>
                        <th><fmt:message key="authors.gender" /></th>
                        <th><fmt:message key="authors.actions" /></th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${not empty auteurs}">
                            <c:forEach var="auteur" items="${auteurs}">
                                <tr>
                                    <td>${auteur.matricule}</td>
                                    <td>${auteur.nom}</td>
                                    <td>${auteur.prenom}</td>
                                    <td>${auteur.genre}</td>
                                    <td>
                                        <button class="btn btn-sm btn-warning" onclick="editAuthor(${auteur.matricule}, '${auteur.nom}', '${auteur.prenom}', '${auteur.genre}')">
                                            <fmt:message key="authors.edit" />
                                        </button>
                                        <form method="post" action="${pageContext.request.contextPath}/auteurs" style="display:inline;">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="matricule" value="${auteur.matricule}">
                                            <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('<fmt:message key="common.confirm_delete" />')">
                                                <fmt:message key="authors.delete" />
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="5" class="text-center"><fmt:message key="authors.no_authors" /></td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </div>
    
    <!-- Add Author Modal -->
    <div class="modal fade" id="addAuthorModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <form method="post" action="${pageContext.request.contextPath}/auteurs">
                    <div class="modal-header">
                        <h5 class="modal-title"><fmt:message key="authors.add" /></h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <input type="hidden" name="action" value="add">
                        <div class="mb-3">
                            <label for="nom" class="form-label"><fmt:message key="authors.lastname" /></label>
                            <input type="text" class="form-control" id="nom" name="nom" required>
                        </div>
                        <div class="mb-3">
                            <label for="prenom" class="form-label"><fmt:message key="authors.firstname" /></label>
                            <input type="text" class="form-control" id="prenom" name="prenom" required>
                        </div>
                        <div class="mb-3">
                            <label for="genre" class="form-label"><fmt:message key="authors.gender" /></label>
                            <select class="form-select" id="genre" name="genre" required>
                                <option value="Masculin"><fmt:message key="gender.male" /></option>
                                <option value="Féminin"><fmt:message key="gender.female" /></option>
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
    
    <!-- Edit Author Modal -->
    <div class="modal fade" id="editAuthorModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <form method="post" action="${pageContext.request.contextPath}/auteurs">
                    <div class="modal-header">
                        <h5 class="modal-title"><fmt:message key="authors.edit" /></h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" id="editMatricule" name="matricule">
                        <div class="mb-3">
                            <label for="editNom" class="form-label"><fmt:message key="authors.lastname" /></label>
                            <input type="text" class="form-control" id="editNom" name="nom" required>
                        </div>
                        <div class="mb-3">
                            <label for="editPrenom" class="form-label"><fmt:message key="authors.firstname" /></label>
                            <input type="text" class="form-control" id="editPrenom" name="prenom" required>
                        </div>
                        <div class="mb-3">
                            <label for="editGenre" class="form-label"><fmt:message key="authors.gender" /></label>
                            <select class="form-select" id="editGenre" name="genre" required>
                                <option value="Masculin"><fmt:message key="gender.male" /></option>
                                <option value="Féminin"><fmt:message key="gender.female" /></option>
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
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function editAuthor(matricule, nom, prenom, genre) {
            document.getElementById('editMatricule').value = matricule;
            document.getElementById('editNom').value = nom;
            document.getElementById('editPrenom').value = prenom;
            document.getElementById('editGenre').value = genre;
            new bootstrap.Modal(document.getElementById('editAuthorModal')).show();
        }
    </script>
</body>
</html>