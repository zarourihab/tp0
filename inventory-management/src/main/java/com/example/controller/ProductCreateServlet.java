package com.example.controller;

import com.example.dao.ProductDAO;
import com.example.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/create-product")
public class ProductCreateServlet extends HttpServlet {
    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        try {
            productDAO = new ProductDAO();
        } catch (Exception e) {
            // هادي غتخليك تشوفي المشكل الحقيقي فـ IntelliJ Console
            System.err.println("CRITICAL: Erreur d'initialisation Hibernate/DAO");
            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // 1. قراءة البيانات مع التأكد أنها ليست null
            String name = request.getParameter("name");
            String description = request.getParameter("description");
            String priceStr = request.getParameter("price");
            String qtyStr = request.getParameter("stockQuantity");
            String sku = request.getParameter("sku");

            // 2. تحويل البيانات بأمان
            BigDecimal price = (priceStr != null && !priceStr.isEmpty()) ? new BigDecimal(priceStr) : BigDecimal.ZERO;
            Integer stockQuantity = (qtyStr != null && !qtyStr.isEmpty()) ? Integer.parseInt(qtyStr) : 0;

            // 3. الحفظ
            Product newProduct = new Product(name, description, price, stockQuantity, sku);

            if (productDAO != null) {
                productDAO.save(newProduct);
                // 4. Redirect باستعمال السياق الكامل (أضمن)
                response.sendRedirect(request.getContextPath() + "/products");
            } else {
                throw new Exception("ProductDAO is NULL - Hibernate failed to start.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            // إلا وقع غلط كيديك لصفحة Error عوض 500 الكحلة
            response.sendRedirect(request.getContextPath() + "/error.jsp");
        }
    }

    // نصيحة: زيدي doGet باش إلا دخلتي للرابط من المتصفح مايعطيكش 500
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/product-form.jsp");
    }
}