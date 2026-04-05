<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Emma's Event Management</title>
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
                    <li class="nav-item active">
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

    <div class="jumbotron hero-section">
        <div class="container">
            <h1 class="display-4">Welcome to Emma's Event Management</h1>
            <p class="lead">Your one-stop platform for creating, managing, and discovering events.</p>
            <hr class="my-4">
            <p>Browse existing events or create your own to share with others.</p>
            <div class="hero-buttons">
                <a class="btn btn-primary btn-lg" href="events" role="button">View Events</a>
                <a class="btn btn-success btn-lg" href="addEvent" role="button">Create an Event</a>
            </div>
        </div>
    </div>

    <div class="container">
        <div class="row event-types-section">
            <div class="col-12">
                <h2 class="text-center mb-4">Explore Events by Type</h2>
            </div>
            
            <div class="col-md-3">
                <div class="card event-type-card">
                    <div class="card-body text-center">
                        <svg class="feather feather-users event-icon" xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                            <circle cx="9" cy="7" r="4"></circle>
                            <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                            <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                        </svg>
                        <h4>Conferences</h4>
                        <p>Professional gatherings and networking events</p>
                        <a href="events?category=Conference" class="btn btn-outline-primary">View Conferences</a>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card event-type-card">
                    <div class="card-body text-center">
                        <svg class="feather feather-heart event-icon" xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                        </svg>
                        <h4>Weddings</h4>
                        <p>Celebrate love with beautiful wedding events</p>
                        <a href="events?category=Wedding" class="btn btn-outline-danger">View Weddings</a>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card event-type-card">
                    <div class="card-body text-center">
                        <svg class="feather feather-book-open event-icon" xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"></path>
                            <path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"></path>
                        </svg>
                        <h4>Workshops</h4>
                        <p>Learn new skills and gain knowledge</p>
                        <a href="events?category=Workshop" class="btn btn-outline-success">View Workshops</a>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3">
                <div class="card event-type-card">
                    <div class="card-body text-center">
                        <svg class="feather feather-music event-icon" xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M9 18V5l12-2v13"></path>
                            <circle cx="6" cy="18" r="3"></circle>
                            <circle cx="18" cy="16" r="3"></circle>
                        </svg>
                        <h4>Parties</h4>
                        <p>Social gatherings and entertainment events</p>
                        <a href="events?category=Party" class="btn btn-outline-warning">View Parties</a>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="row features-section mt-5">
            <div class="col-12">
                <h2 class="text-center mb-4">Platform Features</h2>
            </div>
            
            <div class="col-md-4">
                <div class="feature-card">
                    <svg class="feather feather-calendar feature-icon" xmlns="http://www.w3.org/2000/svg" width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
                        <line x1="16" y1="2" x2="16" y2="6"></line>
                        <line x1="8" y1="2" x2="8" y2="6"></line>
                        <line x1="3" y1="10" x2="21" y2="10"></line>
                    </svg>
                    <h4>Create & Manage Events</h4>
                    <p>Easily create new events and manage all the details in one place.</p>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="feature-card">
                    <svg class="feather feather-check-circle feature-icon" xmlns="http://www.w3.org/2000/svg" width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>
                        <polyline points="22 4 12 14.01 9 11.01"></polyline>
                    </svg>
                    <h4>RSVP & Attendance</h4>
                    <p>Allow attendees to RSVP and track attendance for your events.</p>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="feature-card">
                    <svg class="feather feather-search feature-icon" xmlns="http://www.w3.org/2000/svg" width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="11" cy="11" r="8"></circle>
                        <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                    </svg>
                    <h4>Search & Filter</h4>
                    <p>Find events easily with advanced search and filtering options.</p>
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
