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
                    <input type="text" name="name" class="form-control" placeholder="Search by title" value="${param.name}"/>
                </div>
                <div class="col-md-2">
                    <button type="submit" class="btn btn-primary w-100">Search</button>
                </div>
            </form>

            <!-- Video table -->
            <table class="table table-bordered table-striped align-middle">
                <thead class="table-dark">
