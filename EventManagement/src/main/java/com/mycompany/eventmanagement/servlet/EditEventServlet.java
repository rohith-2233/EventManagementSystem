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
 * Servlet for editing existing events
 * Handles the form submission for updating events
 */
@WebServlet(name = "EditEventServlet", urlPatterns = {"/editEvent"})
public class EditEventServlet extends HttpServlet {

    private EventDAO eventDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        eventDAO = new EventDAO();
    }

    /**
     * Handles GET requests - displays the edit form
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String eventIdStr = request.getParameter("id");
        
        if (eventIdStr == null || eventIdStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/events");
            return;
        }
        
        try {
            int eventId = Integer.parseInt(eventIdStr);
            Event event = eventDAO.getEventById(eventId);
            
            if (event != null) {
                // Set available event types as request attribute
                String[] eventTypes = {"Conference", "Wedding", "Workshop", "Party"};
                request.setAttribute("eventTypes", eventTypes);
                
                // Set the event as request attribute
                request.setAttribute("event", event);
                
                // Forward to the edit event form
                request.getRequestDispatcher("/editEvent.jsp").forward(request, response);
            } else {
                // Event not found
                response.sendRedirect(request.getContextPath() + "/events");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/events");
        }
    }

    /**
     * Handles POST requests - processes form submission
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Get the event ID
        String eventIdStr = request.getParameter("eventId");
        
        if (eventIdStr == null || eventIdStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/events");
            return;
        }
        
        int eventId;
        try {
            eventId = Integer.parseInt(eventIdStr);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/events");
            return;
        }
        
        // Retrieve the existing event
        Event existingEvent = eventDAO.getEventById(eventId);
        
        if (existingEvent == null) {
            response.sendRedirect(request.getContextPath() + "/events");
            return;
        }
        
        // Collect form data
        String eventName = request.getParameter("eventName");
        String eventDateStr = request.getParameter("eventDate");
        String location = request.getParameter("location");
        String description = request.getParameter("description");
        String eventType = request.getParameter("eventType");
        String maxAttendeesStr = request.getParameter("maxAttendees");
        
        // Validate form data
        Map<String, String> errors = new HashMap<>();
        
        if (!ValidationUtil.isValidEventName(eventName)) {
            errors.put("eventName", "Event name is required and must be between 3 and 100 characters.");
        }
        
        Date eventDate = null;
        try {
            SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
            eventDate = dateFormat.parse(eventDateStr);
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
            } else if (maxAttendees < existingEvent.getCurrentAttendees()) {
                errors.put("maxAttendees", "Maximum attendees cannot be less than the current number of attendees (" 
                            + existingEvent.getCurrentAttendees() + ").");
            }
        } catch (NumberFormatException e) {
            errors.put("maxAttendees", "Maximum attendees must be a valid number.");
        }
        
        // If there are validation errors, redisplay the form with error messages
        if (!errors.isEmpty()) {
            String[] eventTypes = {"Conference", "Wedding", "Workshop", "Party"};
            request.setAttribute("eventTypes", eventTypes);
            request.setAttribute("errors", errors);
            
            // Update the event object with the form values
            existingEvent.setEventName(eventName);
            existingEvent.setEventDate(eventDate);
            existingEvent.setLocation(location);
            existingEvent.setDescription(description);
            existingEvent.setEventType(eventType);
            existingEvent.setMaxAttendees(maxAttendees);
            
            request.setAttribute("event", existingEvent);
            request.getRequestDispatcher("/editEvent.jsp").forward(request, response);
            return;
        }
        
        // Update the event with the form values
        existingEvent.setEventName(eventName);
        existingEvent.setEventDate(eventDate);
        existingEvent.setLocation(location);
        existingEvent.setDescription(description);
        existingEvent.setEventType(eventType);
        existingEvent.setMaxAttendees(maxAttendees);
        
        boolean updated = eventDAO.updateEvent(existingEvent);
        
        if (updated) {
            // Event updated successfully
            response.sendRedirect(request.getContextPath() + "/events?action=view&id=" + eventId);
        } else {
            // Error updating event
            request.setAttribute("errorMessage", "Failed to update event. Please try again.");
            String[] eventTypes = {"Conference", "Wedding", "Workshop", "Party"};
            request.setAttribute("eventTypes", eventTypes);
            request.setAttribute("event", existingEvent);
            request.getRequestDispatcher("/editEvent.jsp").forward(request, response);
        }
    }
}
