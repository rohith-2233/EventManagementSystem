package com.mycompany.eventmanagement.servlet;

import com.mycompany.eventmanagement.dao.EventDAO;
import com.mycompany.eventmanagement.model.Event;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet for handling event search and filtering
 * Processes search criteria and returns matching events
 */
@WebServlet(name = "SearchEventsServlet", urlPatterns = {"/searchEvents"})
public class SearchEventsServlet extends HttpServlet {

    private EventDAO eventDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        eventDAO = new EventDAO();
    }

    /**
     * Handles GET requests for searching events
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Get search parameters
        String eventType = request.getParameter("eventType");
        String location = request.getParameter("location");
        String eventDateStr = request.getParameter("eventDate");
        
        Date eventDate = null;
        if (eventDateStr != null && !eventDateStr.trim().isEmpty()) {
            try {
                SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
                eventDate = dateFormat.parse(eventDateStr);
            } catch (ParseException e) {
                // Invalid date format, leave eventDate as null
            }
        }
        
        // Search for events matching criteria
        List<Event> events = eventDAO.searchEvents(eventType, location, eventDate);
        
        // Group events by category for the sidebar
        Map<String, Integer> categories = getCategoryCount(eventDAO.getAllEvents());
        
        // Set attributes for the JSP
        request.setAttribute("events", events);
        request.setAttribute("categories", categories);
        request.setAttribute("searchParams", createSearchParamsMap(eventType, location, eventDateStr));
        
        // Forward to the events JSP
        request.getRequestDispatcher("/events.jsp").forward(request, response);
    }
    
    /**
     * Helper method to count events by category
     */
    private Map<String, Integer> getCategoryCount(List<Event> allEvents) {
        Map<String, Integer> categoryCount = new HashMap<>();
        
        for (Event event : allEvents) {
            String category = event.getEventType();
            categoryCount.put(category, categoryCount.getOrDefault(category, 0) + 1);
        }
        
        return categoryCount;
    }
    
    /**
     * Helper method to create a map of search parameters for repopulating form
     */
    private Map<String, String> createSearchParamsMap(String eventType, String location, String eventDate) {
        Map<String, String> searchParams = new HashMap<>();
        searchParams.put("eventType", eventType != null ? eventType : "");
        searchParams.put("location", location != null ? location : "");
        searchParams.put("eventDate", eventDate != null ? eventDate : "");
        return searchParams;
    }
}
