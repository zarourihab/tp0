<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ include file="includes/header.jsp" %>

<div class="card shadow-sm">
    <div class="card-header bg-primary text-white">
        <h4 class="mb-0">${user != null ? 'Modifier' : 'Ajouter'} un Utilisateur</h4>
    </div>
    <div class="card-body">
        <form action="${pageContext.request.contextPath}/${user != null ? 'update-user' : 'create-user'}" method="post">

            <c:if test="${user != null}">
                <input type="hidden" name="id" value="${user.id}" />
            </c:if>

            <div class="form-group">
                <label>Prénom</label>
                <input type="text" class="form-control" name="firstName" value="${user.firstName}" required>
            </div>

            <div class="form-group">
                <label>Nom</label>
                <input type="text" class="form-control" name="lastName" value="${user.lastName}" required>
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" class="form-control" name="email" value="${user.email}" required>
            </div>

            <div class="form-group">
                <label>Mot de passe</label>
                <input type="password" class="form-control" name="password" ${user == null ? 'required' : ''}>
                <c:if test="${user != null}">
                    <small class="text-muted">Laissez vide pour garder le même mot de passe.</small>
                </c:if>
            </div>

            <div class="mt-4">
                <button type="submit" class="btn btn-success">Enregistrer</button>
                <a href="users" class="btn btn-secondary">Annuler</a>
            </div>
        </form>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>