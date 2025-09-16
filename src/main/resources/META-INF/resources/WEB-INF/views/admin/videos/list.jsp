<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Video List</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow-lg">
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
            <h2 class="mb-0">Video List</h2>
            <a href="${pageContext.request.contextPath}/admin/videos/add" class="btn btn-success btn-sm">
                Add New Video
            </a>
        </div>
        <div class="card-body">

            <!-- Search form -->
            <form class="row g-3 mb-3" action="${pageContext.request.contextPath}/admin/videos/search" method="get">
                <div class="col-md-6">
                    <input type="text" name="name" class="form-control"
                           placeholder="Search by title" value="${param.name}"/>
                </div>
                <div class="col-md-2">
                    <button type="submit" class="btn btn-primary w-100">Search</button>
                </div>
            </form>

            <!-- Video table -->
            <div class="table-responsive">
                <table class="table table-bordered table-striped align-middle">
                    <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Title</th>
                        <th>Description</th>
                        <th>URL</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="video" items="${videos}">
                        <tr>
                            <td>${video.id}</td>
                            <td>${video.title}</td>
                            <td>${video.description}</td>
                            <td>
                                <a href="${video.url}" target="_blank" class="btn btn-outline-info btn-sm">Watch</a>
                            </td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/videos/edit/${video.id}"
                                   class="btn btn-warning btn-sm">Edit</a>
                                <a href="${pageContext.request.contextPath}/admin/videos/delete/${video.id}"
                                   class="btn btn-danger btn-sm"
                                   onclick="return confirm('Are you sure?')">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty videos}">
                        <tr>
                            <td colspan="5" class="text-center text-muted">No videos found</td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
            </div>

        </div>
    </div>
</div>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
