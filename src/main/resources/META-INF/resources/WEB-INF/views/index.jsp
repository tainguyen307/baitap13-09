<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow-lg">
        <div class="card-header bg-primary text-white">
            <h2 class="mb-0">Admin Dashboard</h2>
        </div>
        <div class="card-body">
            <ul class="list-group">
                <li class="list-group-item">
                    <a href="${pageContext.request.contextPath}/admin/categories" class="text-decoration-none">Manage Categories</a>
                </li>
                <li class="list-group-item">
                    <a href="${pageContext.request.contextPath}/admin/users" class="text-decoration-none">Manage Users</a>
                </li>
                <li class="list-group-item">
                    <a href="${pageContext.request.contextPath}/admin/videos" class="text-decoration-none">Manage Videos</a>
                </li>
            </ul>
        </div>
    </div>
</div>

<!-- Bootstrap 5 JS (optional, for dropdowns/modals, etc.) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
