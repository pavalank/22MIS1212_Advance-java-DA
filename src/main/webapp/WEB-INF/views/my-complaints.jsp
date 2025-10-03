<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Complaints - College Complaint System</title>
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
        .badge-declined {
            background: linear-gradient(45deg, #dc3545, #c82333);
            color: white;
        }
        .navbar {
            background: rgba(255,255,255,0.95) !important;
            backdrop-filter: blur(10px);
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-light">
        <div class="container">
            <a class="navbar-brand fw-bold" href="/complaints/form">
                <i class="fas fa-graduation-cap me-2"></i>College Complaint System
            </a>
            <div class="navbar-nav ms-auto">
                <c:set var="user" value="${sessionScope.authUser}" />
                <c:choose>
                    <c:when test="${user != null && user.role == 'STUDENT'}">
                        <a class="nav-link" href="/complaints/form">
                            <i class="fas fa-plus me-1"></i>Submit New Complaint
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

        <!-- Welcome Message -->
        <div class="row mb-4">
            <div class="col-12">
                <div class="card">
                    <div class="card-header text-center">
                        <h3 class="mb-0">
                            <i class="fas fa-user me-2"></i>Welcome, ${studentName}!
                        </h3>
                        <p class="mb-0 mt-2">Manage your submitted complaints</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Complaints Table -->
        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h4 class="mb-0">
                    <i class="fas fa-list me-2"></i>My Complaints
                </h4>
                <a href="/complaints/form" class="btn btn-light">
                    <i class="fas fa-plus me-1"></i>Submit New Complaint
                </a>
            </div>
            <div class="card-body p-0">
                <c:choose>
                    <c:when test="${not empty complaints}">
                        <div class="table-responsive">
                            <table class="table table-hover mb-0">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Category</th>
                                        <th>Description</th>
                                        <th>Status</th>
                                        <th>Submitted</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="complaint" items="${complaints}">
                                        <tr>
                                            <td><strong>#${complaint.id}</strong></td>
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
                                                    <c:when test="${complaint.status == 'DECLINED'}">
                                                        <span class="badge badge-declined">${complaint.status}</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-secondary">${complaint.status}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>${complaint.createdAt}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${complaint.status == 'PENDING'}">
                                                        <div class="btn-group" role="group">
                                                            <a href="/complaints/edit/${complaint.id}" class="btn btn-sm btn-outline-primary" title="Edit">
                                                                <i class="fas fa-edit"></i>
                                                            </a>
                                                            <form action="/complaints/delete/${complaint.id}" method="post" class="d-inline" 
                                                                  onsubmit="return confirm('Are you sure you want to delete this complaint?')">
                                                                <button type="submit" class="btn btn-sm btn-outline-danger" title="Delete">
                                                                    <i class="fas fa-trash"></i>
                                                                </button>
                                                            </form>
                                                        </div>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="text-muted small">No actions available</span>
                                                    </c:otherwise>
                                                </c:choose>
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
                            <p class="text-muted">You haven't submitted any complaints yet.</p>
                            <a href="/complaints/form" class="btn btn-primary">
                                <i class="fas fa-plus me-2"></i>Submit Your First Complaint
                            </a>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- Info Card -->
        <div class="row mt-4">
            <div class="col-12">
                <div class="card">
                    <div class="card-body">
                        <h6 class="card-title">
                            <i class="fas fa-info-circle me-2"></i>Important Information
                        </h6>
                        <ul class="mb-0">
                            <li>You can only <strong>edit</strong> or <strong>delete</strong> complaints with <span class="badge badge-pending">PENDING</span> status.</li>
                            <li>Once a complaint status changes to <span class="badge badge-in-progress">IN_PROGRESS</span>, <span class="badge badge-resolved">RESOLVED</span>, or <span class="badge badge-declined">DECLINED</span>, you cannot modify it.</li>
                            <li>Complaint status is managed by the administration and cannot be changed by students.</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

