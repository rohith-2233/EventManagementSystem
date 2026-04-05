<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${event.eventName} | Emma's Event Management</title>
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
            <div class="col-md-8">
                <div class="card event-details-card">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <div>
                            <span class="badge badge-primary">${event.eventType}</span>
                            <h2 class="mt-2">${event.eventName}</h2>
                        </div>
                        
                        <div>
                            <c:if test="${not event.pastEvent}">
                                <c:choose>
                                    <c:when test="${event.hasAvailableSpace()}">
                                        <span class="badge badge-success">Spots Available: ${event.availableSpaces}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-danger">Event Full</span>
                                    </c:otherwise>
                                </c:choose>
                            </c:if>
                            <c:if test="${event.pastEvent}">
                                <span class="badge badge-secondary">Past Event</span>
                            </c:if>
                        </div>
                    </div>
                    
                    <div class="card-body">
                        <div class="event-meta">
                            <p>
                                <svg class="feather feather-calendar" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
                                    <line x1="16" y1="2" x2="16" y2="6"></line>
                                    <line x1="8" y1="2" x2="8" y2="6"></line>
                                    <line x1="3" y1="10" x2="21" y2="10"></line>
                                </svg>
                                <strong>Date and Time:</strong> <fmt:formatDate value="${event.eventDate}" pattern="EEEE, MMMM dd, yyyy 'at' hh:mm a" />
                            </p>
                            
                            <p>
                                <svg class="feather feather-map-pin" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path>
                                    <circle cx="12" cy="10" r="3"></circle>
                                </svg>
                                <strong>Location:</strong> ${event.location}
                            </p>
                            
                            <p>
                                <svg class="feather feather-users" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                                    <circle cx="9" cy="7" r="4"></circle>
                                    <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                                    <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                                </svg>
                                <strong>Attendance:</strong> ${event.currentAttendees}/${event.maxAttendees} attendees
                            </p>
                            
                            <p>
                                <svg class="feather feather-user" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                                    <circle cx="12" cy="7" r="4"></circle>
                                </svg>
                                <strong>Organizer:</strong> ${event.createdBy}
                            </p>
                        </div>
                        
                        <div class="event-description mt-4">
                            <h4>Description</h4>
                            <p>${event.description}</p>
                        </div>
                        
                        <div class="event-actions mt-4">
                  
                                <!-- Show these buttons if the current user is the event creator -->
                                <a href="editEvent?id=${event.eventId}" class="btn btn-primary">
                                    <svg class="feather feather-edit" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                                        <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                                    </svg>
                                    Edit Event
                                </a>
                                <a href="deleteEvent?id=${event.eventId}" class="btn btn-danger">
                                    <svg class="feather feather-trash-2" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                        <polyline points="3 6 5 6 21 6"></polyline>
                                        <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                                        <line x1="10" y1="11" x2="10" y2="17"></line>
                                        <line x1="14" y1="11" x2="14" y2="17"></line>
                                    </svg>
                                    Delete Event
                                </a>

                            
                            <a href="events" class="btn btn-secondary">
                                <svg class="feather feather-arrow-left" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <line x1="19" y1="12" x2="5" y2="12"></line>
                                    <polyline points="12 19 5 12 12 5"></polyline>
                                </svg>
                                Back to Events
                            </a>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <c:choose>
                    <c:when test="${not event.pastEvent and event.hasAvailableSpace()}">
                        <!-- RSVP form -->
                        <div class="card">
                            <div class="card-header">
                                <h4>RSVP for this Event</h4>
                            </div>
                            <div class="card-body">
                                <form action="rsvp" method="post" id="rsvpForm" novalidate>
                                    <input type="hidden" name="eventId" value="${event.eventId}">
                                    
                                    <div class="form-group">
                                        <label for="userName">Your Name*</label>
                                        <input type="text" class="form-control ${not empty errors.userName ? 'is-invalid' : ''}" 
                                               id="userName" name="userName" value="${rsvpData.userName}" required>
                                        <c:if test="${not empty errors.userName}">
                                            <div class="invalid-feedback">
                                                ${errors.userName}
                                            </div>
                                        </c:if>
                                    </div>
                                    
                                    <div class="form-group">
                                        <label for="userEmail">Email Address*</label>
                                        <input type="email" class="form-control ${not empty errors.userEmail ? 'is-invalid' : ''}" 
                                               id="userEmail" name="userEmail" value="${rsvpData.userEmail}" required>
                                        <c:if test="${not empty errors.userEmail}">
                                            <div class="invalid-feedback">
                                                ${errors.userEmail}
                                            </div>
                                        </c:if>
                                        <small class="form-text text-muted">We'll use this to confirm your RSVP.</small>
                                    </div>
                                    
                                    <div class="form-group">
                                        <label for="attendeeCount">Number of Attendees</label>
                                        <select class="form-control ${not empty errors.attendeeCount ? 'is-invalid' : ''}" 
                                                id="attendeeCount" name="attendeeCount" required>
                                            <c:set var="maxSelectableAttendees" value="${event.availableSpaces > 10 ? 10 : event.availableSpaces}" />
                                            <c:forEach begin="1" end="${maxSelectableAttendees}" var="i">
                                                <option value="${i}" ${rsvpData.attendeeCount == i ? 'selected' : ''}>${i}</option>
                                            </c:forEach>
                                        </select>
                                        <c:if test="${not empty errors.attendeeCount}">
                                            <div class="invalid-feedback">
                                                ${errors.attendeeCount}
                                            </div>
                                        </c:if>
                                        <small class="form-text text-muted">Maximum ${maxSelectableAttendees} per RSVP.</small>
                                    </div>
                                    
                                    <button type="submit" class="btn btn-success btn-block">Submit RSVP</button>
                                </form>
                            </div>
                        </div>
                    </c:when>
                    <c:when test="${event.pastEvent}">
                        <div class="card">
                            <div class="card-header bg-secondary text-white">
                                <h4>Event Completed</h4>
                            </div>
                            <div class="card-body">
                                <p>This event has already taken place. RSVPs are no longer accepted.</p>
                                <p class="text-center">
                                    <svg class="feather feather-calendar" xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                        <rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
                                        <line x1="16" y1="2" x2="16" y2="6"></line>
                                        <line x1="8" y1="2" x2="8" y2="6"></line>
                                        <line x1="3" y1="10" x2="21" y2="10"></line>
                                    </svg>
                                </p>
                                <p>Thank you for your interest in this event.</p>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="card">
                            <div class="card-header bg-danger text-white">
                                <h4>Event Full</h4>
                            </div>
                            <div class="card-body">
                                <p>This event has reached its maximum capacity. No more RSVPs are being accepted at this time.</p>
                                <p class="text-center">
                                    <svg class="feather feather-users" xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                                        <circle cx="9" cy="7" r="4"></circle>
                                        <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                                        <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                                    </svg>
                                </p>
                                <p>Check back later as spots may become available if attendees cancel.</p>
                            </div>
                        </div>
                    </c:otherwise>
                </c:choose>
                
                <!-- Similar events by category -->
                <div class="card mt-4">
                    <div class="card-header">
                        <h4>Similar Events</h4>
                    </div>
                    <div class="card-body">
                        <p>Discover more ${event.eventType} events:</p>
                        <ul class="list-group">
                            <li class="list-group-item">
                                <a href="events?category=${event.eventType}" class="btn btn-outline-primary btn-sm btn-block">
                                    View All ${event.eventType} Events
                                </a>
                            </li>
                        </ul>
                    </div>
                </div>
                
                <!-- Share Event -->
                <div class="card mt-4">
                    <div class="card-header">
                        <h4>Share This Event</h4>
                    </div>
                    <div class="card-body">
                        <div class="social-share-buttons">
                            <button class="btn btn-outline-primary btn-sm share-btn" onclick="shareEvent('facebook')">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-facebook" viewBox="0 0 16 16">
                                    <path d="M16 8.049c0-4.446-3.582-8.05-8-8.05C3.58 0-.002 3.603-.002 8.05c0 4.017 2.926 7.347 6.75 7.951v-5.625h-2.03V8.05H6.75V6.275c0-2.017 1.195-3.131 3.022-3.131.876 0 1.791.157 1.791.157v1.98h-1.009c-.993 0-1.303.621-1.303 1.258v1.51h2.218l-.354 2.326H9.25V16c3.824-.604 6.75-3.934 6.75-7.951z"/>
                                </svg>
                                Facebook
                            </button>
                            <button class="btn btn-outline-info btn-sm share-btn" onclick="shareEvent('twitter')">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-twitter" viewBox="0 0 16 16">
                                    <path d="M5.026 15c6.038 0 9.341-5.003 9.341-9.334 0-.14 0-.282-.006-.422A6.685 6.685 0 0 0 16 3.542a6.658 6.658 0 0 1-1.889.518 3.301 3.301 0 0 0 1.447-1.817 6.533 6.533 0 0 1-2.087.793A3.286 3.286 0 0 0 7.875 6.03a9.325 9.325 0 0 1-6.767-3.429 3.289 3.289 0 0 0 1.018 4.382A3.323 3.323 0 0 1 .64 6.575v.045a3.288 3.288 0 0 0 2.632 3.218 3.203 3.203 0 0 1-.865.115 3.23 3.23 0 0 1-.614-.057 3.283 3.283 0 0 0 3.067 2.277A6.588 6.588 0 0 1 .78 13.58a6.32 6.32 0 0 1-.78-.045A9.344 9.344 0 0 0 5.026 15z"/>
                                </svg>
                                Twitter
                            </button>
                            <button class="btn btn-outline-secondary btn-sm share-btn" onclick="shareEvent('email')">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-envelope" viewBox="0 0 16 16">
                                    <path d="M0 4a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2V4Zm2-1a1 1 0 0 0-1 1v.217l7 4.2 7-4.2V4a1 1 0 0 0-1-1H2Zm13 2.383-4.708 2.825L15 11.105V5.383Zm-.034 6.876-5.64-3.471L8 9.583l-1.326-.795-5.64 3.47A1 1 0 0 0 2 13h12a1 1 0 0 0 .966-.741ZM1 11.105l4.708-2.897L1 5.383v5.722Z"/>
                                </svg>
                                Email
                            </button>
                        </div>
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
    <script>
        function shareEvent(platform) {
            const eventUrl = window.location.href;
            const eventTitle = "${event.eventName}";
            const eventDescription = "Check out this event: ${event.eventName} on ${event.eventDate}";
            
            let shareUrl;
            
            switch(platform) {
                case 'facebook':
                    shareUrl = `https://www.facebook.com/`;
                    break;
                case 'twitter':
                    shareUrl = `https://twitter.com/`;
                    break;
                case 'email':
                    shareUrl = `mailto:?subject=`;
                    break;
                default:
                    return;
            }
            
            window.open(shareUrl, '_blank');
        }
    </script>
</body>
</html>
