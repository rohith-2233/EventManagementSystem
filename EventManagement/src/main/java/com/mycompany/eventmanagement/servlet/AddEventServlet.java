package com.mycompany.eventmanagement.servlet;

import com.mycompany.eventmanagement.dao.EventDAO;
import com.mycompany.eventmanagement.model.Event;
import com.mycompany.eventmanagement.util.ValidationUtil;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet for adding new events
 * Handles the form submission for creating events
 */
@WebServlet(name = "AddEventServlet", urlPatterns = {"/addEvent"})
public class AddEventServlet extends HttpServlet {

    private EventDAO eventDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        eventDAO = new EventDAO();
    }

    /**
     * Handles GET requests - displays the form
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Set available event types as request attribute
        String[] eventTypes = {"Conference", "Wedding", "Workshop", "Party"};
        request.setAttribute("eventTypes", eventTypes);
        
        // Forward to the add event form
        request.getRequestDispatcher("/addEvent.jsp").forward(request, response);
    }

    /**
     * Handles POST requests - processes form submission
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Collect form data
        String eventName = request.getParameter("eventName");
        String eventDateStr = request.getParameter("eventDate");
        String location = request.getParameter("location");
        String description = request.getParameter("description");
        String eventType = request.getParameter("eventType");
        String maxAttendeesStr = request.getParameter("maxAttendees");
        String createdBy = request.getParameter("createdBy");
        
        // Validate form data
        Map<String, String> errors = new HashMap<>();
        
        if (!ValidationUtil.isValidEventName(eventName)) {
            errors.put("eventName", "Event name is required and must be between 3 and 100 characters.");
        }
        
        Date eventDate = null;
        try {
            SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
            eventDate = dateFormat.parse(eventDateStr);
            
            // Check if the date is in the future
            if (eventDate.before(new Date())) {
                errors.put("eventDate", "Event date must be in the future.");
            }
        } catch (ParseException | NullPointerException e) {
            errors.put("eventDate", "Invalid date format. Please use the date picker.");
        }
        
        if (!ValidationUtil.isValidLocation(location)) {
            errors.put("location", "Location is required and must be between 3 and 200 characters.");
        }
        
        if (description == null || description.trim().isEmpty()) {
            errors.put("description", "Description is required.");
        }
        
        if (eventType == null || eventType.trim().isEmpty()) {
            errors.put("eventType", "Event type is required.");
        }
        
        int maxAttendees = 0;
        try {
            maxAttendees = Integer.parseInt(maxAttendeesStr);
            if (maxAttendees <= 0) {
                errors.put("maxAttendees", "Maximum attendees must be a positive number.");
            }
        } catch (NumberFormatException e) {
            errors.put("maxAttendees", "Maximum attendees must be a valid number.");
        }
        
        if (!ValidationUtil.isValidEmail(createdBy)) {
            errors.put("createdBy", "Please enter a valid email address.");
        }
        
        // If there are validation errors, redisplay the form with error messages
        if (!errors.isEmpty()) {
            String[] eventTypes = {"Conference", "Wedding", "Workshop", "Party"};
            request.setAttribute("eventTypes", eventTypes);
            request.setAttribute("errors", errors);
            request.setAttribute("event", createEventFromRequest(request));
            request.getRequestDispatcher("/addEvent.jsp").forward(request, response);
            return;
        }
        
        // Create and save the event
        Event event = new Event();
        event.setEventName(eventName);
        event.setEventDate(eventDate);
        event.setLocation(location);
        event.setDescription(description);
        event.setEventType(eventType);
        event.setMaxAttendees(maxAttendees);
        event.setCreatedBy(createdBy);
        
        int eventId = eventDAO.addEvent(event);
        
        if (eventId > 0) {
            // Event added successfully
            response.sendRedirect(request.getContextPath() + "/events?action=view&id=" + eventId);
        } else {
            // Error adding event
            request.setAttribute("errorMessage", "Failed to add event. Please try again.");
            String[] eventTypes = {"Conference", "Wedding", "Workshop", "Party"};
            request.setAttribute("eventTypes", eventTypes);
            request.setAttribute("event", event);
            request.getRequestDispatcher("/addEvent.jsp").forward(request, response);
        }
    }
    
    /**
     * Helper method to create an Event object from request parameters
     * Used to repopulate form fields in case of validation errors
     */
    private Event createEventFromRequest(HttpServletRequest request) {
        Event event = new Event();
        event.setEventName(request.getParameter("eventName"));
        
        String eventDateStr = request.getParameter("eventDate");
        if (eventDateStr != null && !eventDateStr.isEmpty()) {
            try {
                SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
                event.setEventDate(dateFormat.parse(eventDateStr));
            } catch (ParseException e) {
                // If parsing fails, leave the date null
            }
        }
        
        event.setLocation(request.getParameter("location"));
        event.setDescription(request.getParameter("description"));
        event.setEventType(request.getParameter("eventType"));
        
        String maxAttendeesStr = request.getParameter("maxAttendees");
        if (maxAttendeesStr != null && !maxAttendeesStr.isEmpty()) {
            try {
                event.setMaxAttendees(Integer.parseInt(maxAttendeesStr));
            } catch (NumberFormatException e) {
                // If parsing fails, leave maxAttendees as default
            }
        }
        
        event.setCreatedBy(request.getParameter("createdBy"));
        
        return event;
    }
}
