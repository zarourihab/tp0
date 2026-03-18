<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/header.jsp" %>
<div class="alert alert-danger">
    <h3>Erreur Système</h3>
    <p>Un problème est survenu avec la base de données.</p>
    <p>Message: ${pageContext.exception.message}</p>
    <a href="${pageContext.request.contextPath}/" class="btn btn-primary">Retour</a>
</div>
<%@ include file="includes/footer.jsp" %>