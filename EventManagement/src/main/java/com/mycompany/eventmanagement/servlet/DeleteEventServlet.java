package com.mycompany.eventmanagement.servlet;

import com.mycompany.eventmanagement.dao.EventDAO;
import com.mycompany.eventmanagement.model.Event;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet for deleting events
 * Handles the deletion of events by ID
 */
@WebServlet(name = "DeleteEventServlet", urlPatterns = {"/deleteEvent"})
public class DeleteEventServlet extends HttpServlet {

    private EventDAO eventDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        eventDAO = new EventDAO();
    }

    /**
     * Handles GET requests for event deletion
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
            
            // Get the event details to verify it exists
            Event event = eventDAO.getEventById(eventId);
            
            if (event != null) {
                // Display confirmation page
                request.setAttribute("event", event);
                request.getRequestDispatcher("/WEB-INF/deleteEventConfirmation.jsp").forward(request, response);
            } else {
                // Event not found
                response.sendRedirect(request.getContextPath() + "/events");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/events");
        }
    }

    /**
     * Handles POST requests for confirming event deletion
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String eventIdStr = request.getParameter("eventId");
        String confirmation = request.getParameter("confirmation");
        
        if (eventIdStr == null || eventIdStr.trim().isEmpty() ||
            confirmation == null || !confirmation.equals("yes")) {
            response.sendRedirect(request.getContextPath() + "/events");
            return;
        }
        
        try {
            int eventId = Integer.parseInt(eventIdStr);
            boolean deleted = eventDAO.deleteEvent(eventId);
            
            if (deleted) {
                // Success message
                request.getSession().setAttribute("successMessage", "Event deleted successfully.");
            } else {
                // Error message
                request.getSession().setAttribute("errorMessage", "Failed to delete event.");
            }
            
            response.sendRedirect(request.getContextPath() + "/events");
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/events");
        }
    }
}
