<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Event | Emma's Event Management</title>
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

    <div class="container mt-4">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <div class="card">
                    <div class="card-header">
                        <h2>Edit Event</h2>
                    </div>
                    <div class="card-body">
                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger">
                                ${errorMessage}
                            </div>
                        </c:if>
                        
                        <c:if test="${empty event}">
                            <div class="alert alert-danger">
                                Event not found.
                            </div>
                            <a href="events" class="btn btn-primary">Back to Events</a>
                        </c:if>
                        
                        <c:if test="${not empty event}">
                            <form action="editEvent" method="post" id="eventForm" novalidate>
                                <input type="hidden" name="eventId" value="${event.eventId}">
                                
                                <div class="form-group">
                                    <label for="eventName">Event Name*</label>
                                    <input type="text" class="form-control ${not empty errors.eventName ? 'is-invalid' : ''}" 
                                           id="eventName" name="eventName" value="${event.eventName}" required>
                                    <c:if test="${not empty errors.eventName}">
                                        <div class="invalid-feedback">
                                            ${errors.eventName}
                                        </div>
                                    </c:if>
                                </div>
                                
                                <div class="form-group">
                                    <label for="eventDate">Event Date and Time*</label>
                                    <input type="datetime-local" class="form-control ${not empty errors.eventDate ? 'is-invalid' : ''}" 
                                           id="eventDate" name="eventDate" 
                                           value="<fmt:formatDate value="${event.eventDate}" pattern="yyyy-MM-dd'T'HH:mm" />" required>
                                    <c:if test="${not empty errors.eventDate}">
                                        <div class="invalid-feedback">
                                            ${errors.eventDate}
                                        </div>
                                    </c:if>
                                </div>
                                
                                <div class="form-group">
                                    <label for="location">Location*</label>
                                    <input type="text" class="form-control ${not empty errors.location ? 'is-invalid' : ''}" 
                                           id="location" name="location" value="${event.location}" required>
                                    <c:if test="${not empty errors.location}">
                                        <div class="invalid-feedback">
                                            ${errors.location}
                                        </div>
                                    </c:if>
                                </div>
                                
                                <div class="form-group">
                                    <label for="eventType">Event Type*</label>
                                    <select class="form-control ${not empty errors.eventType ? 'is-invalid' : ''}" 
                                            id="eventType" name="eventType" required>
                                        <option value="">Select Event Type</option>
                                        <c:forEach items="${eventTypes}" var="type">
                                            <option value="${type}" ${event.eventType == type ? 'selected' : ''}>${type}</option>
                                        </c:forEach>
                                    </select>
                                    <c:if test="${not empty errors.eventType}">
                                        <div class="invalid-feedback">
                                            ${errors.eventType}
                                        </div>
                                    </c:if>
                                </div>
                                
                                <div class="form-group">
                                    <label for="maxAttendees">Maximum Attendees*</label>
                                    <input type="number" class="form-control ${not empty errors.maxAttendees ? 'is-invalid' : ''}" 
                                           id="maxAttendees" name="maxAttendees" value="${event.maxAttendees}" 
                                           min="${event.currentAttendees}" required>
                                    <small class="form-text text-muted">Current attendees: ${event.currentAttendees}</small>
                                    <c:if test="${not empty errors.maxAttendees}">
                                        <div class="invalid-feedback">
                                            ${errors.maxAttendees}
                                        </div>
                                    </c:if>
                                </div>
                                
                                <div class="form-group">
                                    <label for="description">Description*</label>
                                    <textarea class="form-control ${not empty errors.description ? 'is-invalid' : ''}" 
                                              id="description" name="description" rows="4" required>${event.description}</textarea>
                                    <c:if test="${not empty errors.description}">
                                        <div class="invalid-feedback">
                                            ${errors.description}
                                        </div>
                                    </c:if>
                                </div>
                                
                                <div class="form-group">
                                    <label>Created By: ${event.createdBy}</label>
                                    <input type="hidden" name="createdBy" value="${event.createdBy}">
                                </div>
                                
                                <div class="form-group">
                                    <button type="submit" class="btn btn-primary">Update Event</button>
                                    <a href="events?action=view&id=${event.eventId}" class="btn btn-secondary">Cancel</a>
                                    <a href="deleteEvent?id=${event.eventId}" class="btn btn-danger float-right">Delete Event</a>
                                </div>
                            </form>
                        </c:if>
                    </div>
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
    <script src="js/validation.js"></script>
</body>
</html>
