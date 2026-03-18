<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/header.jsp" %>
<h2>${product != null ? 'Modifier' : 'Ajouter'} Produit</h2>
<form action="${pageContext.request.contextPath}/${product != null ? 'update-product' : 'create-product'}" method="post">
    <c:if test="${product != null}"><input type="hidden" name="id" value="${product.id}"></c:if>
    <div class="form-group"><label>Nom</label><input type="text" name="name" class="form-control" value="${product.name}" required></div>
    <div class="form-group"><label>Prix</label><input type="number" step="0.01" name="price" class="form-control" value="${product.price}" required></div>
    <div class="form-group"><label>Quantité</label><input type="number" name="stockQuantity" class="form-control" value="${product.stockQuantity}" required></div>
    <div class="form-group"><label>SKU</label><input type="text" name="sku" class="form-control" value="${product.sku}" required></div>
    <button type="submit" class="btn btn-primary">Enregistrer</button>
</form>
<%@ include file="includes/footer.jsp" %>