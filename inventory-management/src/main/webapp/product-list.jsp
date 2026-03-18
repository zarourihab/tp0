<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/header.jsp" %>

<div class="d-flex justify-content-between align-items-center mb-4">
    <h2>Liste des Produits</h2>

    <a href="${pageContext.request.contextPath}/product-form" class="btn btn-success">
        <i class="fas fa-plus"></i> Nouveau Produit
    </a>
</div>

<table class="table table-striped table-hover shadow-sm">
    <thead class="table-dark">
        <tr>
            <th>ID</th>
            <th>Nom</th>
            <th>Description</th>
            <th>Prix</th>
            <th>Stock</th>
            <th>Actions</th>
        </tr>
    </thead>

    <tbody>
        <c:forEach var="p" items="${products}">
            <tr>
                <td>${p.id}</td>
                <td><strong>${p.name}</strong></td>
                <td>${p.description}</td>
                <td>${p.price} DH</td>

                <td>
                    <span class="badge ${p.stockQuantity > 5 ? 'bg-info' : 'bg-danger'}">
                        ${p.stockQuantity}
                    </span>
                </td>

                <td>
                    <a href="${pageContext.request.contextPath}/product-form?action=edit&id=${p.id}"
                       class="btn btn-sm btn-warning">
                        <i class="fas fa-edit"></i>
                    </a>

                    <a href="${pageContext.request.contextPath}/delete-product?id=${p.id}"
                       class="btn btn-sm btn-danger"
                       onclick="return confirm('Êtes-vous sûr ?')">
                        <i class="fas fa-trash"></i>
                    </a>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

<%@ include file="includes/footer.jsp" %>