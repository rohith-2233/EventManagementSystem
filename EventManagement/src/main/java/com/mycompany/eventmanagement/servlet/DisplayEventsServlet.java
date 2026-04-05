package com.mycompany.eventmanagement.servlet;

import com.mycompany.eventmanagement.dao.EventDAO;
import com.mycompany.eventmanagement.model.Event;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet for displaying events
 * Handles requests to view events by category or all events
 */
@WebServlet(name = "DisplayEventsServlet", urlPatterns = {"/events"})
public class DisplayEventsServlet extends HttpServlet {

    private EventDAO eventDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        eventDAO = new EventDAO();
    }

    /**
     * Handles GET requests for displaying events
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if (action != null && action.equals("view")) {
            // View single event
            int eventId = Integer.parseInt(request.getParameter("id"));
            Event event = eventDAO.getEventById(eventId);
            
            if (event != null) {
                request.setAttribute("event", event);
                request.getRequestDispatcher("/eventDetails.jsp").forward(request, response);
            } else {
                request.setAttribute("errorMessage", "Event not found.");
                request.getRequestDispatcher("/events.jsp").forward(request, response);
            }
        } else {
            // Display events by category
            String category = request.getParameter("category");
            List<Event> events;

            if (category != null && !category.isEmpty()) {
                events = eventDAO.getEventsByType(category);
                request.setAttribute("currentCategory", category);
            } else {
                events = eventDAO.getAllEvents();
            }

            // Group events by category for the sidebar
            Map<String, Integer> categories = getCategoryCount(eventDAO.getAllEvents());
            
            request.setAttribute("events", events);
            request.setAttribute("categories", categories);
            request.getRequestDispatcher("/events.jsp").forward(request, response);
        }
    }

    /**
     * Helper method to count events by category
     * 
     * @param allEvents List of all events
     * @return Map of category names to counts
     */
    private Map<String, Integer> getCategoryCount(List<Event> allEvents) {
        Map<String, Integer> categoryCount = new HashMap<>();
        
        for (Event event : allEvents) {
            String category = event.getEventType();
            categoryCount.put(category, categoryCount.getOrDefault(category, 0) + 1);
        }
        
        return categoryCount;
    }
}
