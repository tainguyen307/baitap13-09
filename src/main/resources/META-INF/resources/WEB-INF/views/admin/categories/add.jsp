<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add/Edit Category</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow-lg">
        <div class="card-header bg-primary text-white">
            <h2 class="mb-0">Add / Edit Category</h2>
        </div>
        <div class="card-body">
            <form:form method="post" modelAttribute="category" 
                       action="${pageContext.request.contextPath}/admin/categories/saveOrUpdate">
                <form:hidden path="id"/>

                <div class="mb-3">
                    <label class="form-label">Category Name</label>
                    <form:input path="categoryName" cssClass="form-control"/>
                </div>

                <button type="submit" class="btn btn-success">Save</button>
                <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-secondary">Back to list</a>
            </form:form>
        </div>
    </div>
</div>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
