<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaints List - College Complaint Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        .card-header {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            border-radius: 15px 15px 0 0 !important;
            padding: 1.5rem;
        }
        .btn-primary {
            background: linear-gradient(45deg, #667eea, #764ba2);
            border: none;
            border-radius: 25px;
            padding: 8px 20px;
            font-weight: 600;
        }
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        .btn-sm {
            border-radius: 20px;
            padding: 5px 15px;
        }
        .table {
            border-radius: 10px;
            overflow: hidden;
        }
        .table thead th {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            border: none;
            font-weight: 600;
        }
        .table tbody tr:hover {
            background-color: rgba(102, 126, 234, 0.1);
        }
        .badge {
            border-radius: 20px;
            padding: 6px 12px;
            font-weight: 500;
        }
        .badge-pending {
            background: linear-gradient(45deg, #ffc107, #ff8c00);
            color: white;
        }
        .badge-resolved {
            background: linear-gradient(45deg, #28a745, #20c997);
            color: white;
        }
        .badge-in-progress {
            background: linear-gradient(45deg, #17a2b8, #6f42c1);
            color: white;
        }
        .navbar {
            background: rgba(255,255,255,0.95) !important;
            backdrop-filter: blur(10px);
        }
        .stats-card {
            background: rgba(255,255,255,0.9);
            border-radius: 15px;
            padding: 1.5rem;
            margin-bottom: 1rem;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .search-section {
            background: rgba(255,255,255,0.9);
            border-radius: 15px;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-light">
        <div class="container">
            <a class="navbar-brand fw-bold" href="/complaints/list">
                <i class="fas fa-graduation-cap me-2"></i>College Complaint System
            </a>
            <div class="navbar-nav ms-auto">
                <c:set var="user" value="${sessionScope.authUser}" />
                <c:choose>
                    <c:when test="${user != null && user.role == 'ADMIN'}">
                        <a class="nav-link" href="/complaints/list">
                            <i class="fas fa-list me-1"></i>All Complaints
                        </a>
                        <a class="nav-link" href="/complaints/statistics">
                            <i class="fas fa-chart-bar me-1"></i>Statistics
                        </a>
                        <form action="/auth/logout" method="post" class="d-inline ms-2">
                            <button class="btn btn-link nav-link" type="submit"><i class="fas fa-sign-out-alt me-1"></i>Logout (Admin)</button>
                        </form>
                    </c:when>
                    <c:when test="${user != null && user.role == 'STUDENT'}">
                        <a class="nav-link" href="/complaints/form">
                            <i class="fas fa-plus me-1"></i>Submit Complaint
                        </a>
                        <a class="nav-link" href="/complaints/my-complaints">
                            <i class="fas fa-list me-1"></i>My Complaints
                        </a>
                        <form action="/auth/logout" method="post" class="d-inline ms-2">
                            <button class="btn btn-link nav-link" type="submit"><i class="fas fa-sign-out-alt me-1"></i>Logout (${sessionScope.studentName})</button>
                        </form>
                    </c:when>
                    <c:otherwise>
                        <a class="nav-link" href="/auth/login"><i class="fas fa-user me-1"></i>Login</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <!-- Flash Messages -->
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle me-2"></i>${successMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle me-2"></i>${errorMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- Statistics Cards -->
        <div class="row mb-4">
            <div class="col-md-4">
                <div class="stats-card text-center">
                    <h4 class="text-primary mb-1">${totalComplaints}</h4>
                    <p class="mb-0 text-muted">Total Complaints</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stats-card text-center">
                    <h4 class="text-warning mb-1">${pendingComplaints}</h4>
                    <p class="mb-0 text-muted">Pending</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stats-card text-center">
                    <h4 class="text-success mb-1">${totalComplaints - pendingComplaints}</h4>
                    <p class="mb-0 text-muted">Resolved</p>
                </div>
            </div>
        </div>

        <!-- Search Section -->
        <div class="search-section">
            <h5 class="mb-3">
                <i class="fas fa-search me-2"></i>Search Complaints
            </h5>
            <div class="row">
                <div class="col-md-4 mb-2">
                    <form action="/complaints/search/department" method="get" class="d-flex">
                        <input type="text" name="department" class="form-control me-2" placeholder="Search by Department">
                        <button type="submit" class="btn btn-outline-primary btn-sm">
                            <i class="fas fa-search"></i>
                        </button>
                    </form>
                </div>
                <div class="col-md-4 mb-2">
                    <form action="/complaints/search/category" method="get" class="d-flex">
                        <input type="text" name="category" class="form-control me-2" placeholder="Search by Category">
                        <button type="submit" class="btn btn-outline-primary btn-sm">
                            <i class="fas fa-search"></i>
                        </button>
                    </form>
                </div>
                <div class="col-md-4 mb-2">
                    <form action="/complaints/search/name" method="get" class="d-flex">
                        <input type="text" name="name" class="form-control me-2" placeholder="Search by Student Name">
                        <button type="submit" class="btn btn-outline-primary btn-sm">
                            <i class="fas fa-search"></i>
                        </button>
                    </form>
                </div>
            </div>
            <c:if test="${not empty searchType}">
                <div class="mt-2">
                    <span class="badge bg-info">Search Results for ${searchType}: "${searchValue}"</span>
                    <a href="/complaints/list" class="btn btn-sm btn-outline-secondary ms-2">Clear Search</a>
                </div>
            </c:if>
        </div>

        <!-- Complaints Table -->
        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h4 class="mb-0">
                    <i class="fas fa-list me-2"></i>Complaints List
                </h4>
                <c:set var="user" value="${sessionScope.authUser}" />
                <c:if test="${user != null && user.role == 'STUDENT'}">
                    <a href="/complaints/form" class="btn btn-light">
                        <i class="fas fa-plus me-1"></i>Submit New Complaint
                    </a>
                </c:if>
            </div>
            <div class="card-body p-0">
                <c:choose>
                    <c:when test="${not empty complaints}">
                        <div class="table-responsive">
                            <table class="table table-hover mb-0">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Student Name</th>
                                        <th>Department</th>
                                        <th>Category</th>
                                        <th>Description</th>
                                        <th>Status</th>
                                        <th>Created Date</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="complaint" items="${complaints}">
                                        <tr>
                                            <td><strong>#${complaint.id}</strong></td>
                                            <td>${complaint.name}</td>
                                            <td>
                                                <span class="badge bg-secondary">${complaint.department}</span>
                                            </td>
                                            <td>
                                                <span class="badge bg-info">${complaint.category}</span>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${fn:length(complaint.description) > 50}">
                                                        ${fn:substring(complaint.description, 0, 50)}...
                                                    </c:when>
                                                    <c:otherwise>
                                                        ${complaint.description}
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${complaint.status == 'PENDING'}">
                                                        <span class="badge badge-pending">${complaint.status}</span>
                                                    </c:when>
                                                    <c:when test="${complaint.status == 'RESOLVED'}">
                                                        <span class="badge badge-resolved">${complaint.status}</span>
                                                    </c:when>
                                                    <c:when test="${complaint.status == 'IN_PROGRESS'}">
                                                        <span class="badge badge-in-progress">${complaint.status}</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-secondary">${complaint.status}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                ${complaint.createdAt}
                                            </td>
                                            <td>
                                                <div class="btn-group" role="group">
                                                    <a href="/complaints/${complaint.id}" class="btn btn-sm btn-outline-primary" title="View Details">
                                                        <i class="fas fa-eye"></i>
                                                    </a>
                                                    <c:set var="user" value="${sessionScope.authUser}" />
                                                    <c:if test="${user != null && user.role == 'ADMIN'}">
                                                        <c:if test="${complaint.status == 'PENDING'}">
                                                            <form action="/complaints/${complaint.id}/status" method="post" class="d-inline">
                                                                <input type="hidden" name="status" value="IN_PROGRESS">
                                                                <button type="submit" class="btn btn-sm btn-outline-warning" title="Mark In Progress">
                                                                    <i class="fas fa-play"></i>
                                                                </button>
                                                            </form>
                                                            <form action="/complaints/${complaint.id}/status" method="post" class="d-inline">
                                                                <input type="hidden" name="status" value="RESOLVED">
                                                                <button type="submit" class="btn btn-sm btn-outline-success" title="Mark Resolved">
                                                                    <i class="fas fa-check"></i>
                                                                </button>
                                                            </form>
                                                            <form action="/complaints/${complaint.id}/status" method="post" class="d-inline">
                                                                <input type="hidden" name="status" value="DECLINED">
                                                                <button type="submit" class="btn btn-sm btn-outline-danger" title="Decline">
                                                                    <i class="fas fa-ban"></i>
                                                                </button>
                                                            </form>
                                                        </c:if>
                                                        <c:if test="${complaint.status == 'IN_PROGRESS'}">
                                                            <form action="/complaints/${complaint.id}/status" method="post" class="d-inline">
                                                                <input type="hidden" name="status" value="RESOLVED">
                                                                <button type="submit" class="btn btn-sm btn-outline-success" title="Mark Resolved">
                                                                    <i class="fas fa-check"></i>
                                                                </button>
                                                            </form>
                                                            <form action="/complaints/${complaint.id}/status" method="post" class="d-inline">
                                                                <input type="hidden" name="status" value="DECLINED">
                                                                <button type="submit" class="btn btn-sm btn-outline-danger" title="Decline">
                                                                    <i class="fas fa-ban"></i>
                                                                </button>
                                                            </form>
                                                        </c:if>
                                                    </c:if>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="text-center py-5">
                            <i class="fas fa-inbox fa-3x text-muted mb-3"></i>
                            <h5 class="text-muted">No complaints found</h5>
                            <p class="text-muted">
                                <c:choose>
                                    <c:when test="${not empty searchType}">
                                        No complaints match your search criteria.
                                    </c:when>
                                    <c:otherwise>
                                        No complaints have been submitted yet.
                                    </c:otherwise>
                                </c:choose>
                            </p>
                            <c:set var="user" value="${sessionScope.authUser}" />
                            <c:if test="${user != null && user.role == 'STUDENT'}">
                                <a href="/complaints/form" class="btn btn-primary">
                                    <i class="fas fa-plus me-2"></i>Submit First Complaint
                                </a>
                            </c:if>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
