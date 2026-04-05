package com.mycompany.eventmanagement.servlet;

import com.mycompany.eventmanagement.dao.EventDAO;
import com.mycompany.eventmanagement.dao.RSVPDAO;
import com.mycompany.eventmanagement.model.Event;
import com.mycompany.eventmanagement.model.RSVP;
import com.mycompany.eventmanagement.util.ValidationUtil;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.HashMap;
import java.util.Map;

/**
 * Servlet for handling RSVPs to events
 * Processes user RSVPs and updates event attendance
 */
@WebServlet(name = "RSVPServlet", urlPatterns = {"/rsvp"})
public class RSVPServlet extends HttpServlet {

    private EventDAO eventDAO;
    private RSVPDAO rsvpDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        eventDAO = new EventDAO();
        rsvpDAO = new RSVPDAO();
    }

    /**
     * Handles POST requests for RSVPs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String eventIdStr = request.getParameter("eventId");
        String userName = request.getParameter("userName");
        String userEmail = request.getParameter("userEmail");
        String attendeeCountStr = request.getParameter("attendeeCount");
        
        Map<String, String> errors = new HashMap<>();
        
        // Validate input
        if (eventIdStr == null || eventIdStr.trim().isEmpty()) {
            errors.put("general", "Invalid event selected.");
        }
        
        if (!ValidationUtil.isValidName(userName)) {
            errors.put("userName", "Please enter a valid name (between 2 and 100 characters).");
        }
        
        if (!ValidationUtil.isValidEmail(userEmail)) {
            errors.put("userEmail", "Please enter a valid email address.");
        }
        
        int attendeeCount = 1;
        if (attendeeCountStr != null && !attendeeCountStr.trim().isEmpty()) {
            try {
                attendeeCount = Integer.parseInt(attendeeCountStr);
                if (attendeeCount <= 0) {
                    errors.put("attendeeCount", "Number of attendees must be at least 1.");
                }
            } catch (NumberFormatException e) {
                errors.put("attendeeCount", "Please enter a valid number for attendees.");
            }
        }
        
        int eventId = 0;
        try {
            eventId = Integer.parseInt(eventIdStr);
        } catch (NumberFormatException e) {
            errors.put("general", "Invalid event ID.");
        }
        
        // If there are validation errors, redisplay the event details with error messages
        if (!errors.isEmpty()) {
            request.setAttribute("errors", errors);
            request.setAttribute("rsvpData", createRSVPDataMap(userName, userEmail, attendeeCount));
            
            // Forward back to the event details page
            response.sendRedirect(request.getContextPath() + "/events?action=view&id=" + eventId);
            return;
        }
        
        // Get the event to check availability
        Event event = eventDAO.getEventById(eventId);
        
        if (event == null) {
            response.sendRedirect(request.getContextPath() + "/events");
            return;
        }
        
        // Check if the event has already occurred
        if (event.isPastEvent()) {
            request.getSession().setAttribute("errorMessage", "Cannot RSVP to a past event.");
            response.sendRedirect(request.getContextPath() + "/events?action=view&id=" + eventId);
            return;
        }
        
        // Check if there's enough space
        if (event.getCurrentAttendees() + attendeeCount > event.getMaxAttendees()) {
            request.getSession().setAttribute("errorMessage", 
                    "Not enough space available. Only " + event.getAvailableSpaces() + 
                    " spots left, but you requested " + attendeeCount + ".");
            response.sendRedirect(request.getContextPath() + "/events?action=view&id=" + eventId);
            return;
        }
        
        // Check if the user has already RSVP'd
        RSVP existingRSVP = rsvpDAO.getUserRSVP(eventId, userEmail);
        
        if (existingRSVP != null) {
            // Update the existing RSVP
            int oldAttendeeCount = existingRSVP.getAttendeeCount();
            existingRSVP.setAttendeeCount(attendeeCount);
            existingRSVP.setUserName(userName);
            
            rsvpDAO.createRSVP(existingRSVP); // This method handles updates too
            
            // Update the event's attendee count
            int newTotalAttendees = event.getCurrentAttendees() - oldAttendeeCount + attendeeCount;
            event.setCurrentAttendees(newTotalAttendees);
            eventDAO.updateAttendeeCount(eventId, newTotalAttendees);
            
            request.getSession().setAttribute("successMessage", "Your RSVP has been updated successfully!");
        } else {
            // Create a new RSVP
            RSVP rsvp = new RSVP(eventId, userName, userEmail, attendeeCount);
            
            int rsvpId = rsvpDAO.createRSVP(rsvp);
            
            if (rsvpId > 0) {
                // Update the event's attendee count
                int newTotalAttendees = event.getCurrentAttendees() + attendeeCount;
                event.setCurrentAttendees(newTotalAttendees);
                eventDAO.updateAttendeeCount(eventId, newTotalAttendees);
                
                request.getSession().setAttribute("successMessage", "Thank you for your RSVP!");
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to process your RSVP. Please try again.");
            }
        }
        
        // Redirect back to the event details
        response.sendRedirect(request.getContextPath() + "/events?action=view&id=" + eventId);
    }
    
    /**
     * Helper method to create a map of RSVP data for repopulating form
     */
    private Map<String, String> createRSVPDataMap(String userName, String userEmail, int attendeeCount) {
        Map<String, String> rsvpData = new HashMap<>();
        rsvpData.put("userName", userName);
        rsvpData.put("userEmail", userEmail);
        rsvpData.put("attendeeCount", String.valueOf(attendeeCount));
        return rsvpData;
    }
}
