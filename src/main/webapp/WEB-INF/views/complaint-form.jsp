<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Submit Complaint - College Complaint Management</title>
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
            padding: 10px 30px;
            font-weight: 600;
        }
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        .form-control {
            border-radius: 10px;
            border: 2px solid #e9ecef;
            padding: 12px 15px;
        }
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .form-label {
            font-weight: 600;
            color: #495057;
        }
        .alert {
            border-radius: 10px;
            border: none;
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
                        <a class="nav-link" href="/complaints/my-complaints">
                            <i class="fas fa-list me-1"></i>My Complaints
                        </a>
                        <form action="/auth/logout" method="post" class="d-inline ms-2">
                            <button class="btn btn-link nav-link" type="submit"><i class="fas fa-sign-out-alt me-1"></i>Logout (${sessionScope.studentName})</button>
                        </form>
                    </c:when>
                    <c:otherwise>
                        <a class="nav-link" href="/auth/login"><i class="fas fa-user me-1"></i>Login</a>
                        <a class="nav-link" href="/auth/register"><i class="fas fa-user-plus me-1"></i>Register</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                <div class="card">
                    <div class="card-header text-center">
                        <h3 class="mb-0">
                            <i class="fas fa-comment-dots me-2"></i>Submit a Complaint
                        </h3>
                        <p class="mb-0 mt-2">Help us improve by reporting issues</p>
                    </div>
                    <div class="card-body p-4">
                        <!-- Display flash messages -->
                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                <i class="fas fa-exclamation-triangle me-2"></i>${errorMessage}
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        </c:if>

                        <form:form modelAttribute="complaint" action="/complaints/submit" method="post" novalidate="novalidate">
                            <div class="mb-3">
                                <label for="name" class="form-label">
                                    <i class="fas fa-user me-1"></i>Student Name
                                </label>
                                <form:input path="name" class="form-control" id="name" placeholder="Enter your full name" />
                                <form:errors path="name" class="text-danger small" />
                            </div>

                            <div class="mb-3">
                                <label for="studentId" class="form-label">
                                    <i class="fas fa-id-card me-1"></i>Student ID
                                </label>
                                <form:input path="studentId" class="form-control" id="studentId" placeholder="Enter your student ID" />
                                <form:errors path="studentId" class="text-danger small" />
                            </div>

                            <div class="mb-3">
                                <label for="department" class="form-label">
                                    <i class="fas fa-building me-1"></i>Department
                                </label>
                                <form:select path="department" class="form-control" id="department">
                                    <option value="">Select Department</option>
                                    <option value="Computer Science">Computer Science</option>
                                    <option value="Electronics">Electronics</option>
                                    <option value="Mechanical">Mechanical</option>
                                    <option value="Civil">Civil</option>
                                    <option value="Electrical">Electrical</option>
                                    <option value="Information Technology">Information Technology</option>
                                    <option value="Management">Management</option>
                                    <option value="Other">Other</option>
                                </form:select>
                                <form:errors path="department" class="text-danger small" />
                            </div>

                            <div class="mb-3">
                                <label for="category" class="form-label">
                                    <i class="fas fa-tags me-1"></i>Category
                                </label>
                                <form:select path="category" class="form-control" id="category">
                                    <option value="">Select Category</option>
                                    <option value="Wi-Fi Issues">Wi-Fi Issues</option>
                                    <option value="Maintenance">Maintenance</option>
                                    <option value="Mess Feedback">Mess Feedback</option>
                                    <option value="Library">Library</option>
                                    <option value="Hostel">Hostel</option>
                                    <option value="Transport">Transport</option>
                                    <option value="Academic">Academic</option>
                                    <option value="Administrative">Administrative</option>
                                    <option value="Other">Other</option>
                                </form:select>
                                <form:errors path="category" class="text-danger small" />
                            </div>

                            <div class="mb-4">
                                <label for="description" class="form-label">
                                    <i class="fas fa-align-left me-1"></i>Description
                                </label>
                                <form:textarea path="description" class="form-control" id="description" 
                                    rows="5" placeholder="Please provide detailed description of your complaint..." />
                                <form:errors path="description" class="text-danger small" />
                                <div class="form-text">Please provide as much detail as possible to help us resolve your issue quickly.</div>
                            </div>

                            <div class="d-grid gap-2">
                                <button type="submit" class="btn btn-primary btn-lg">
                                    <i class="fas fa-paper-plane me-2"></i>Submit Complaint
                                </button>
                                <a href="/complaints/my-complaints" class="btn btn-outline-secondary">
                                    <i class="fas fa-arrow-left me-2"></i>My Complaints
                                </a>
                            </div>
                        </form:form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Form validation
        (function() {
            'use strict';
            window.addEventListener('load', function() {
                var forms = document.getElementsByClassName('needs-validation');
                var validation = Array.prototype.filter.call(forms, function(form) {
                    form.addEventListener('submit', function(event) {
                        if (form.checkValidity() === false) {
                            event.preventDefault();
                            event.stopPropagation();
                        }
                        form.classList.add('was-validated');
                    }, false);
                });
            }, false);
        })();
    </script>
</body>
</html>
