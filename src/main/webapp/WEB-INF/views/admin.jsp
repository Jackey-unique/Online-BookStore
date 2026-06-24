<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - Readers' Market</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<jsp:include page="partials/header.jsp"/>
<main class="page-shell">
    <section class="section-heading">
        <div>
            <p class="eyebrow">Admin Console</p>
            <h1>Book Management</h1>
        </div>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/catalog">Back to Catalog</a>
    </section>

    <section class="admin-layout">
        <div class="admin-form-card">
            <h3><c:choose><c:when test="${not empty editingBook}">Edit Book</c:when><c:otherwise>Add Book</c:otherwise></c:choose></h3>
            <form class="form-grid" action="${pageContext.request.contextPath}/admin/books" method="post" enctype="multipart/form-data">
                <input type="hidden" name="action" value="${not empty editingBook ? 'update' : 'create'}">
                <c:if test="${not empty editingBook}">
                    <input type="hidden" name="id" value="${editingBook.id}">
                </c:if>
                <label>Title
                    <input type="text" name="title" value="${editingBook.title}" required>
                </label>
                <label>Author
                    <input type="text" name="author" value="${editingBook.author}" required>
                </label>
                <label>Price
                    <input type="number" step="0.01" min="0" name="price" value="${editingBook.price}" required>
                </label>
                <label>Stock
                    <input type="number" min="0" name="stock" value="${editingBook.stock}" required>
                </label>
                <label>Cover Image
                    <span class="file-upload-control">
                        <input id="coverFile" class="file-upload-input" type="file" name="coverFile" accept="image/png,image/jpeg,image/gif,image/webp">
                        <button class="btn btn-secondary" type="button" onclick="document.getElementById('coverFile').click();">Choose Cover Image</button>
                        <span id="coverFileName" class="file-upload-name">No file selected</span>
                    </span>
                    <span class="helper-text">Upload a local cover image. Leave empty while editing to keep the current cover.</span>
                </label>
                <label>Cover URL
                    <input type="url" name="coverUrl" value="${editingBook.coverUrl}" placeholder="Or paste an image URL">
                </label>
                <label>Category
                    <select name="categoryId" required>
                        <c:forEach items="${categories}" var="category">
                            <option value="${category.id}" ${not empty editingBook && editingBook.categoryId == category.id ? 'selected' : ''}>${category.name}</option>
                        </c:forEach>
                    </select>
                </label>
                <label>Description
                    <textarea name="description" rows="4" required>${editingBook.description}</textarea>
                </label>
                <button class="btn btn-primary btn-full" type="submit">Save Book</button>
            </form>
        </div>

        <div class="admin-table-card">
            <table class="cart-table">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Title</th>
                    <th>Category</th>
                    <th>Author</th>
                    <th>Price</th>
                    <th>Stock</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${books}" var="book">
                    <tr>
                        <td>${book.id}</td>
                        <td>${book.title}</td>
                        <td>${book.categoryName}</td>
                        <td>${book.author}</td>
                        <td>$${book.price}</td>
                        <td>${book.stock}</td>
                        <td class="action-cell">
                            <a class="btn btn-secondary" href="${pageContext.request.contextPath}/admin/books?editId=${book.id}">Edit</a>
                            <form action="${pageContext.request.contextPath}/admin/books" method="post">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="id" value="${book.id}">
                                <button class="btn btn-danger" type="submit">Delete</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </section>
</main>
<script>
    const coverInput = document.getElementById("coverFile");
    const coverFileName = document.getElementById("coverFileName");
    if (coverInput && coverFileName) {
        coverInput.addEventListener("change", function () {
            coverFileName.textContent = coverInput.files.length > 0 ? coverInput.files[0].name : "No file selected";
        });
    }
</script>
</body>
</html>
