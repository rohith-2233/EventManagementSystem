<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Events | Emma's Event Management</title>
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
                    <li class="nav-item active">
                        <a class="nav-link" href="events">Events</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="addEvent">Create Event</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <c:if test="${not empty sessionScope.successMessage}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                ${sessionScope.successMessage}
                <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <c:remove var="successMessage" scope="session" />
        </c:if>
        
        <c:if test="${not empty sessionScope.errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                ${sessionScope.errorMessage}
                <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <c:remove var="errorMessage" scope="session" />
        </c:if>
        
        <div class="row">
            <!-- Sidebar -->
            <div class="col-md-3">
                <div class="card mb-4">
                    <div class="card-header">
                        <h5 class="mb-0">Search Events</h5>
                    </div>
                    <div class="card-body">
                        <form action="searchEvents" method="get">
                            <div class="form-group">
                                <label for="eventType">Event Type</label>
                                <select class="form-control" id="eventType" name="eventType">
                                    <option value="">All Types</option>
                                    <option value="Conference" ${searchParams.eventType == 'Conference' ? 'selected' : ''}>Conference</option>
                                    <option value="Wedding" ${searchParams.eventType == 'Wedding' ? 'selected' : ''}>Wedding</option>
                                    <option value="Workshop" ${searchParams.eventType == 'Workshop' ? 'selected' : ''}>Workshop</option>
                                    <option value="Party" ${searchParams.eventType == 'Party' ? 'selected' : ''}>Party</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label for="location">Location</label>
                                <input type="text" class="form-control" id="location" name="location" value="${searchParams.location}">
                            </div>
                            <div class="form-group">
                                <label for="eventDate">Date</label>
                                <input type="date" class="form-control" id="eventDate" name="eventDate" value="${searchParams.eventDate}">
                            </div>
                            <button type="submit" class="btn btn-primary btn-block">Search</button>
                        </form>
                    </div>
                </div>
                
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0">Categories</h5>
                    </div>
                    <div class="card-body">
                        <ul class="list-group">
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                <a href="events">All Events</a>
                            </li>
                            <c:forEach items="${categories}" var="category">
                                <li class="list-group-item d-flex justify-content-between align-items-center ${currentCategory == category.key ? 'active' : ''}">
                                    <a href="events?category=${category.key}" class="${currentCategory == category.key ? 'text-white' : ''}">
                                        ${category.key}
                                    </a>
                                    <span class="badge badge-${currentCategory == category.key ? 'light' : 'primary'} badge-pill">${category.value}</span>
                                </li>
                            </c:forEach>
                        </ul>
                    </div>
                </div>
            </div>
            
            <!-- Main content -->
            <div class="col-md-9">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h2>
                        <c:choose>
                            <c:when test="${not empty currentCategory}">
                                ${currentCategory} Events
                            </c:when>
                            <c:otherwise>
                                All Events
                            </c:otherwise>
                        </c:choose>
                    </h2>
                    <a href="addEvent" class="btn btn-success">Create New Event</a>
                </div>
                
                <c:choose>
                    <c:when test="${empty events}">
                        <div class="alert alert-info">
                            No events found. Please try a different search or create a new event.
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="row">
                            <c:forEach items="${events}" var="event">
                                <div class="col-md-6 mb-4">
                                    <div class="card h-100 event-card">
                                        <div class="card-header">
                                            <span class="badge badge-primary">${event.eventType}</span>
                                            <h5 class="card-title mt-2">${event.eventName}</h5>
                                        </div>
                                        <div class="card-body">
                                            <p class="card-text">
                                                <svg class="feather feather-calendar" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                                    <rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
                                                    <line x1="16" y1="2" x2="16" y2="6"></line>
                                                    <line x1="8" y1="2" x2="8" y2="6"></line>
                                                    <line x1="3" y1="10" x2="21" y2="10"></line>
                                                </svg>
                                                <fmt:formatDate value="${event.eventDate}" pattern="MMM dd, yyyy 'at' hh:mm a" />
                                            </p>
                                            <p class="card-text">
                                                <svg class="feather feather-map-pin" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                                    <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path>
                                                    <circle cx="12" cy="10" r="3"></circle>
                                                </svg>
                                                ${event.location}
                                            </p>
                                            <p class="card-text">
                                                <svg class="feather feather-users" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                                    <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                                                    <circle cx="9" cy="7" r="4"></circle>
                                                    <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                                                    <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                                                </svg>
                                                ${event.currentAttendees}/${event.maxAttendees} attendees
                                            </p>
                                            <div class="mt-3">
                                                <a href="events?action=view&id=${event.eventId}" class="btn btn-primary btn-sm">View Details</a>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:otherwise>
                </c:choose>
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
