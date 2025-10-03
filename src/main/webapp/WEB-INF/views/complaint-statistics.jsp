<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Statistics - College Complaint Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
            text-align: center;
        }
        .stats-number {
            font-size: 2.5rem;
            font-weight: bold;
            margin-bottom: 0.5rem;
        }
        .chart-container {
            background: rgba(255,255,255,0.9);
            border-radius: 15px;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            height: 360px;
            position: relative;
        }
        .chart-container canvas {
            width: 100% !important;
            height: 100% !important;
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
                        <a class="nav-link active" href="/complaints/statistics">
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
        <c:set var="user" value="${sessionScope.authUser}" />
        <c:if test="${user == null || user.role != 'ADMIN'}">
            <div class="alert alert-warning" role="alert">
                Admin access required to view statistics. Please <a href="/auth/login" class="alert-link">login</a> as admin.
            </div>
        </c:if>

        <c:set var="safeTotal" value="${totalComplaints != null ? totalComplaints : 0}" />
        <c:set var="safePending" value="${pendingComplaints != null ? pendingComplaints : 0}" />
        <c:set var="deptStats" value="${empty departmentStats ? null : departmentStats}" />
        <c:set var="catStats" value="${empty categoryStats ? null : categoryStats}" />
        <div class="row mb-4">
            <div class="col-12">
                <div class="card">
                    <div class="card-header text-center">
                        <h3 class="mb-0">
                            <i class="fas fa-chart-bar me-2"></i>Complaint Statistics Dashboard
                        </h3>
                        <p class="mb-0 mt-2">Overview of complaint data and trends</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Summary Statistics -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="stats-card">
                    <div class="stats-number text-primary">${safeTotal}</div>
                    <p class="mb-0 text-muted">Total Complaints</p>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stats-card">
                    <div class="stats-number text-warning">${safePending}</div>
                    <p class="mb-0 text-muted">Pending</p>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stats-card">
                    <div class="stats-number text-info">${safeTotal - safePending}</div>
                    <p class="mb-0 text-muted">Resolved</p>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stats-card">
                    <c:choose>
                        <c:when test="${safeTotal > 0}">
                            <div class="stats-number text-success">
                                ${(safeTotal - safePending) * 100 / safeTotal}%
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="stats-number text-success">0%</div>
                        </c:otherwise>
                    </c:choose>
                    <p class="mb-0 text-muted">Resolution Rate</p>
                </div>
            </div>
        </div>

        <!-- Charts Row -->
        <div class="row">
            <!-- Department Statistics -->
            <div class="col-md-6">
                <div class="chart-container">
                    <h5 class="mb-3">
                        <i class="fas fa-building me-2"></i>Complaints by Department
                    </h5>
                    <canvas id="departmentChart"></canvas>
                </div>
            </div>

            <!-- Category Statistics -->
            <div class="col-md-6">
                <div class="chart-container">
                    <h5 class="mb-3">
                        <i class="fas fa-tags me-2"></i>Complaints by Category
                    </h5>
                    <canvas id="categoryChart"></canvas>
                </div>
            </div>
        </div>

        <!-- Detailed Statistics Tables -->
        <div class="row mt-4">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0">
                            <i class="fas fa-building me-2"></i>Department Breakdown
                        </h5>
                    </div>
                    <div class="card-body">
                        <c:choose>
                            <c:when test="${not empty deptStats}">
                                <div class="table-responsive">
                                    <table class="table table-sm">
                                        <thead>
                                            <tr>
                                                <th>Department</th>
                                                <th>Count</th>
                                                <th>Percentage</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="stat" items="${deptStats}">
                                                <tr>
                                                    <td>${stat[0]}</td>
                                                    <td><span class="badge bg-primary">${stat[1]}</span></td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${safeTotal > 0}">
                                                                ${(stat[1] * 100 / safeTotal)}%
                                                            </c:when>
                                                            <c:otherwise>0%</c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <p class="text-muted text-center">No department statistics available</p>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0">
                            <i class="fas fa-tags me-2"></i>Category Breakdown
                        </h5>
                    </div>
                    <div class="card-body">
                        <c:choose>
                            <c:when test="${not empty catStats}">
                                <div class="table-responsive">
                                    <table class="table table-sm">
                                        <thead>
                                            <tr>
                                                <th>Category</th>
                                                <th>Count</th>
                                                <th>Percentage</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="stat" items="${catStats}">
                                                <tr>
                                                    <td>${stat[0]}</td>
                                                    <td><span class="badge bg-info">${stat[1]}</span></td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${safeTotal > 0}">
                                                                ${(stat[1] * 100 / safeTotal)}%
                                                            </c:when>
                                                            <c:otherwise>0%</c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <p class="text-muted text-center">No category statistics available</p>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>

        <!-- Action Buttons -->
        <div class="row mt-4">
            <div class="col-12 text-center">
                <a href="/complaints/list" class="btn btn-primary me-2">
                    <i class="fas fa-list me-1"></i>View All Complaints
                </a>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Department Chart
        const departmentCanvas = document.getElementById('departmentChart');
        const departmentCtx = departmentCanvas ? departmentCanvas.getContext('2d') : null;
        const departmentData = {
            labels: [
                <c:if test="${not empty deptStats}">
                    <c:forEach var="stat" items="${deptStats}" varStatus="loop">
                        '${stat[0]}'<c:if test="${!loop.last}">,</c:if>
                    </c:forEach>
                </c:if>
            ],
            datasets: [{
                data: [
                    <c:if test="${not empty deptStats}">
                        <c:forEach var="stat" items="${deptStats}" varStatus="loop">
                            ${stat[1]}<c:if test="${!loop.last}">,</c:if>
                        </c:forEach>
                    </c:if>
                ],
                backgroundColor: [
                    '#FF6384', '#36A2EB', '#FFCE56', '#4BC0C0', 
                    '#9966FF', '#FF9F40', '#FF6384', '#C9CBCF'
                ]
            }]
        };

        if (departmentCtx && departmentData.labels.length > 0) {
            new Chart(departmentCtx, {
                type: 'doughnut',
                data: departmentData,
                options: {
                    responsive: true,
                    maintainAspectRatio: true,
                    aspectRatio: 1.6,
                    plugins: {
                        legend: { position: 'bottom' }
                    },
                    animation: { duration: 300 }
                }
            });
        }

        // Category Chart
        const categoryCanvas = document.getElementById('categoryChart');
        const categoryCtx = categoryCanvas ? categoryCanvas.getContext('2d') : null;
        const categoryData = {
            labels: [
                <c:if test="${not empty catStats}">
                    <c:forEach var="stat" items="${catStats}" varStatus="loop">
                        '${stat[0]}'<c:if test="${!loop.last}">,</c:if>
                    </c:forEach>
                </c:if>
            ],
            datasets: [{
                data: [
                    <c:if test="${not empty catStats}">
                        <c:forEach var="stat" items="${catStats}" varStatus="loop">
                            ${stat[1]}<c:if test="${!loop.last}">,</c:if>
                        </c:forEach>
                    </c:if>
                ],
                backgroundColor: [
                    '#FF6384', '#36A2EB', '#FFCE56', '#4BC0C0', 
                    '#9966FF', '#FF9F40', '#FF6384', '#C9CBCF'
                ]
            }]
        };

        if (categoryCtx && categoryData.labels.length > 0) {
            new Chart(categoryCtx, {
                type: 'pie',
                data: categoryData,
                options: {
                    responsive: true,
                    maintainAspectRatio: true,
                    aspectRatio: 1.6,
                    plugins: {
                        legend: { position: 'bottom' }
                    },
                    animation: { duration: 300 }
                }
            });
        }
    </script>
</body>
</html>
