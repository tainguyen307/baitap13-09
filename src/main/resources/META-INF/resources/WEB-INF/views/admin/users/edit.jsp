<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit User</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow-lg">
        <div class="card-header bg-warning text-dark">
            <h2 class="mb-0">Edit User</h2>
        </div>
        <div class="card-body">
            <form:form method="post" modelAttribute="user"
                       action="${pageContext.request.contextPath}/admin/users/saveOrUpdate">

                <form:hidden path="id"/>

                <div class="mb-3">
                    <label class="form-label">Username</label>
                    <form:input path="username" cssClass="form-control"/>
                </div>

                <div class="mb-3">
                    <label class="form-label">Email</label>
                    <form:input path="email" cssClass="form-control"/>
                </div>

                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <form:password path="password" cssClass="form-control"/>
                </div>

                <div class="mb-3">
                    <label class="form-label">Role</label>
                    <form:input path="role" cssClass="form-control"/>
                </div>

                <button type="submit" class="btn btn-primary">Update</button>
                <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-secondary">Back to list</a>
            </form:form>
        </div>
    </div>
</div>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
