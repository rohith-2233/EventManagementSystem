<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error | Emma's Event Management</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">Emma's Event Management</a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="index.jsp">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="events">Events</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="addEvent">Create Event</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container error-container">
        <div class="row">
            <div class="col-md-8 offset-md-2 text-center">
                <svg xmlns="http://www.w3.org/2000/svg" width="80" height="80" fill="currentColor" class="bi bi-exclamation-triangle text-danger mb-4" viewBox="0 0 16 16">
                    <path d="M7.938 2.016A.13.13 0 0 1 8.002 2a.13.13 0 0 1 .063.016.146.146 0 0 1 .054.057l6.857 11.667c.036.06.035.124.002.183a.163.163 0 0 1-.054.06.116.116 0 0 1-.066.017H1.146a.115.115 0 0 1-.066-.017.163.163 0 0 1-.054-.06.176.176 0 0 1 .002-.183L7.884 2.073a.147.147 0 0 1 .054-.057zm1.044-.45a1.13 1.13 0 0 0-1.96 0L.165 13.233c-.457.778.091 1.767.98 1.767h13.713c.889 0 1.438-.99.98-1.767L8.982 1.566z"/>
                    <path d="M7.002 12a1 1 0 1 1 2 0 1 1 0 0 1-2 0zM7.1 5.995a.905.905 0 1 1 1.8 0l-.35 3.507a.552.552 0 0 1-1.1 0L7.1 5.995z"/>
                </svg>
                
                <h1 class="error-code">
                    <c:choose>
                        <c:when test="${pageContext.errorData.statusCode != null}">
                            ${pageContext.errorData.statusCode}
                        </c:when>
                        <c:otherwise>
                            Error
                        </c:otherwise>
                    </c:choose>
                </h1>
                
                <h2 class="error-message">
                    <c:choose>
                        <c:when test="${pageContext.errorData.statusCode == 404}">
                            Page Not Found
                        </c:when>
                        <c:when test="${pageContext.errorData.statusCode == 500}">
                            Internal Server Error
                        </c:when>
                        <c:otherwise>
                            Something went wrong
                        </c:otherwise>
                    </c:choose>
                </h2>
                
                <p class="lead">
                    <c:choose>
                        <c:when test="${pageContext.errorData.statusCode == 404}">
                            The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.
                        </c:when>
                        <c:when test="${pageContext.errorData.statusCode == 500}">
                            We're experiencing some technical difficulties. Please try again later.
                        </c:when>
                        <c:otherwise>
                            An unexpected error occurred. Our team has been notified and is working to fix the issue.
                        </c:otherwise>
                    </c:choose>
                </p>
                
                <c:if test="${not empty pageContext.exception}">
                    <div class="alert alert-danger mt-4">
                        <p><strong>Error Details:</strong> ${pageContext.exception.message}</p>
                    </div>
                </c:if>
                
                <div class="mt-4">
                    <a href="index.jsp" class="btn btn-primary mr-3">Go to Homepage</a>
                    <a href="events" class="btn btn-outline-secondary">View Events</a>
                </div>
            </div>
        </div>
    </div>

    <footer class="footer bg-dark text-white mt-5 py-4">
        <div class="container">
            <div class="row">
                <div class="col-md-6">
                    <h5>Emma's Event Management</h5>
                    <p>Your one-stop platform for creating, managing, and discovering events.</p>
                </div>
                <div class="col-md-3">
                    <h5>Quick Links</h5>
                    <ul class="list-unstyled">
                        <li><a href="index.jsp" class="text-white">Home</a></li>
                        <li><a href="events" class="text-white">Events</a></li>
                        <li><a href="addEvent" class="text-white">Create Event</a></li>
                    </ul>
                </div>
                <div class="col-md-3">
                    <h5>Contact</h5>
                    <address class="text-white">
                        <p>Email: info@emma-events.com</p>
                        <p>Phone: (123) 456-7890</p>
                    </address>
                </div>
            </div>
            <div class="row mt-3">
                <div class="col-12 text-center">
                    <p class="mb-0">&copy; 2025 Emma's Event Management. All rights reserved.</p>
                </div>
            </div>
        </div>
    </footer>
    
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
