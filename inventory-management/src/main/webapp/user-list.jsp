 <%@ page contentType="text/html;charset=UTF-8" language="java" %>
 <%@ taglib uri="jakarta.tags.core" prefix="c" %>
 <%@ include file="includes/header.jsp" %>

 <div class="d-flex justify-content-between align-items-center">
     <h2>Liste des Utilisateurs</h2>
     <a href="${pageContext.request.contextPath}/user-form" class="btn btn-success">
         <i class="fas fa-plus"></i> Ajouter un Utilisateur
     </a>
 </div>
 <hr>

 <table class="table table-hover table-bordered shadow-sm">
     <thead class="thead-dark">
         <tr>
             <th>ID</th>
             <th>Prénom</th>
             <th>Nom</th>
             <th>Email</th>
             <th>Actions</th>
         </tr>
     </thead>
     <tbody>
         <c:forEach var="u" items="${users}">
             <tr>
                 <td>${u.id}</td>
                 <td>${u.firstName}</td>
                 <td>${u.lastName}</td>
                 <td>${u.email}</td>
                 <td>
                     <a href="user-form?action=edit&id=${u.id}" class="btn btn-primary btn-sm">Modifier</a>
                     <a href="delete-user?id=${u.id}" class="btn btn-danger btn-sm"
                        onclick="return confirm('Voulez-vous vraiment supprimer cet utilisateur ?')">Supprimer</a>
                 </td>
             </tr>
         </c:forEach>
     </tbody>
 </table>

 <%@ include file="includes/footer.jsp" %>