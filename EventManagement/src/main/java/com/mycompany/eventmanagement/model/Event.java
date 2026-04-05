package com.mycompany.eventmanagement.model;

import java.util.Date;

/**
 * Model class representing an Event entity
 */
public class Event {
    private int eventId;
    private String eventName;
    private Date eventDate;
    private String location;
    private String description;
    private String eventType;
    private int maxAttendees;
    private int currentAttendees;
    private String createdBy;
    
    // Default constructor
    public Event() {
        this.currentAttendees = 0;
    }
    
    // Parameterized constructor
    public Event(String eventName, Date eventDate, String location, String description, 
                String eventType, int maxAttendees, String createdBy) {
        this.eventName = eventName;
        this.eventDate = eventDate;
        this.location = location;
        this.description = description;
        this.eventType = eventType;
        this.maxAttendees = maxAttendees;
        this.createdBy = createdBy;
        this.currentAttendees = 0;
    }
    
    // Getters and Setters
    public int getEventId() {
        return eventId;
    }
    
    public void setEventId(int eventId) {
        this.eventId = eventId;
    }
    
    public String getEventName() {
        return eventName;
    }
    
    public void setEventName(String eventName) {
        this.eventName = eventName;
    }
    
    public Date getEventDate() {
        return eventDate;
    }
    
    public void setEventDate(Date eventDate) {
        this.eventDate = eventDate;
    }
    
    public String getLocation() {
        return location;
    }
    
    public void setLocation(String location) {
        this.location = location;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public String getEventType() {
        return eventType;
    }
    
    public void setEventType(String eventType) {
        this.eventType = eventType;
    }
    
    public int getMaxAttendees() {
        return maxAttendees;
    }
    
    public void setMaxAttendees(int maxAttendees) {
        this.maxAttendees = maxAttendees;
    }
    
    public int getCurrentAttendees() {
        return currentAttendees;
    }
    
    public void setCurrentAttendees(int currentAttendees) {
        this.currentAttendees = currentAttendees;
    }
    
    public String getCreatedBy() {
        return createdBy;
    }
    
    public void setCreatedBy(String createdBy) {
        this.createdBy = createdBy;
    }
    
    /**
     * Checks if the event has available space for more attendees
     * 
     * @return true if there is available space, false otherwise
     */
    public boolean hasAvailableSpace() {
        return currentAttendees < maxAttendees;
    }
    
    /**
     * Gets the number of available spaces for attendees
     * 
     * @return Number of available spaces
     */
    public int getAvailableSpaces() {
        return maxAttendees - currentAttendees;
    }
    
    /**
     * Checks if the event has already occurred
     * 
     * @return true if the event date is in the past, false otherwise
     */
    public boolean isPastEvent() {
        return eventDate.before(new Date());
    }
    
    @Override
    public String toString() {
        return "Event{" + "eventId=" + eventId + ", eventName=" + eventName + 
               ", eventDate=" + eventDate + ", location=" + location + 
               ", eventType=" + eventType + ", attendees=" + currentAttendees + 
               "/" + maxAttendees + '}';
    }
}
