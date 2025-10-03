<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaint Details - College Complaint Management</title>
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
        .badge {
            border-radius: 20px;
            padding: 8px 16px;
            font-weight: 500;
            font-size: 0.9rem;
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
        .detail-item {
            background: rgba(255,255,255,0.9);
            border-radius: 10px;
            padding: 1rem;
            margin-bottom: 1rem;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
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

        <div class="row">
            <div class="col-md-8">
                <div class="card">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h4 class="mb-0">
                            <i class="fas fa-file-alt me-2"></i>Complaint Details
                        </h4>
                        <span class="badge bg-light text-dark">ID: #${complaint.id}</span>
                    </div>
                    <div class="card-body">
                        <div class="detail-item">
                            <h6 class="text-muted mb-2">
                                <i class="fas fa-user me-1"></i>Student Name
                            </h6>
                            <h5 class="mb-0">${complaint.name}</h5>
                        </div>

                        <div class="detail-item">
                            <h6 class="text-muted mb-2">
                                <i class="fas fa-building me-1"></i>Department
                            </h6>
                            <span class="badge bg-secondary fs-6">${complaint.department}</span>
                        </div>

                        <div class="detail-item">
                            <h6 class="text-muted mb-2">
                                <i class="fas fa-tags me-1"></i>Category
                            </h6>
                            <span class="badge bg-info fs-6">${complaint.category}</span>
                        </div>

                        <div class="detail-item">
                            <h6 class="text-muted mb-2">
                                <i class="fas fa-align-left me-1"></i>Description
                            </h6>
                            <p class="mb-0 fs-5">${complaint.description}</p>
                        </div>

                        <div class="detail-item">
                            <h6 class="text-muted mb-2">
                                <i class="fas fa-calendar me-1"></i>Submitted Date
                            </h6>
                            <p class="mb-0 fs-5">
                                ${complaint.createdAt}
                            </p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0">
                            <i class="fas fa-cogs me-2"></i>Status & Actions
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="mb-3">
                            <h6 class="text-muted mb-2">Current Status</h6>
                            <c:choose>
                                <c:when test="${complaint.status == 'PENDING'}">
                                    <span class="badge badge-pending fs-6">${complaint.status}</span>
                                </c:when>
                                <c:when test="${complaint.status == 'RESOLVED'}">
                                    <span class="badge badge-resolved fs-6">${complaint.status}</span>
                                </c:when>
                                <c:when test="${complaint.status == 'IN_PROGRESS'}">
                                    <span class="badge badge-in-progress fs-6">${complaint.status}</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge bg-secondary fs-6">${complaint.status}</span>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <div class="mb-3">
                            <h6 class="text-muted mb-2">Update Status</h6>
                            <c:if test="${complaint.status == 'PENDING'}">
                                <form action="/complaints/${complaint.id}/status" method="post" class="mb-2">
                                    <input type="hidden" name="status" value="IN_PROGRESS">
                                    <button type="submit" class="btn btn-warning btn-sm w-100">
                                        <i class="fas fa-play me-1"></i>Mark In Progress
                                    </button>
                                </form>
                                <form action="/complaints/${complaint.id}/status" method="post" class="mb-2">
                                    <input type="hidden" name="status" value="RESOLVED">
                                    <button type="submit" class="btn btn-success btn-sm w-100">
                                        <i class="fas fa-check me-1"></i>Mark Resolved
                                    </button>
                                </form>
                            </c:if>
                            <c:if test="${complaint.status == 'IN_PROGRESS'}">
                                <form action="/complaints/${complaint.id}/status" method="post" class="mb-2">
                                    <input type="hidden" name="status" value="RESOLVED">
                                    <button type="submit" class="btn btn-success btn-sm w-100">
                                        <i class="fas fa-check me-1"></i>Mark Resolved
                                    </button>
                                </form>
                            </c:if>
                        </div>

                        <div class="mb-3">
                            <h6 class="text-muted mb-2">Actions</h6>
                            <a href="/complaints/list" class="btn btn-outline-primary btn-sm w-100 mb-2">
                                <i class="fas fa-arrow-left me-1"></i>Back to List
                            </a>
                            <c:set var="user" value="${sessionScope.authUser}" />
                            <c:if test="${user != null && user.role == 'STUDENT'}">
                                <form action="/complaints/delete/${complaint.id}" method="post" 
                                      onsubmit="return confirm('Are you sure you want to delete this complaint? This action cannot be undone.')">
                                    <button type="submit" class="btn btn-outline-danger btn-sm w-100">
                                        <i class="fas fa-trash me-1"></i>Delete Complaint
                                    </button>
                                </form>
                            </c:if>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
