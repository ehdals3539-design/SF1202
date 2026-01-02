<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  
  <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>

  <!-- Top Navbar -->
  <nav class="navbar navbar-expand-lg navbar-custom px-4">
    <a class="navbar-brand" href="/board/list">게시판</a>
    <div class="collapse navbar-collapse">
      <ul class="navbar-nav me-auto">
      </ul>
      <span class="navbar-text">
      </span>
    </div>
  </nav>

  <!-- Sidebar + Content -->
    <!-- Sidebar -->
    <div class="sidebar pt-3">
      <div class="list-group list-group-flush">
      </div>
    </div>

    <!-- Main Content -->
