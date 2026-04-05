package com.mycompany.eventmanagement.model;

/**
 * Model class representing an RSVP entity
 */
public class RSVP {
    private int rsvpId;
    private int eventId;
    private String userName;
    private String userEmail;
    private int attendeeCount;
    
    // Default constructor
    public RSVP() {
        this.attendeeCount = 1;
    }
    
    // Parameterized constructor
    public RSVP(int eventId, String userName, String userEmail, int attendeeCount) {
        this.eventId = eventId;
        this.userName = userName;
        this.userEmail = userEmail;
        this.attendeeCount = attendeeCount;
    }
    
    // Getters and Setters
    public int getRsvpId() {
        return rsvpId;
    }
    
    public void setRsvpId(int rsvpId) {
        this.rsvpId = rsvpId;
    }
    
    public int getEventId() {
        return eventId;
    }
    
    public void setEventId(int eventId) {
        this.eventId = eventId;
    }
    
    public String getUserName() {
        return userName;
    }
    
    public void setUserName(String userName) {
        this.userName = userName;
    }
    
    public String getUserEmail() {
        return userEmail;
    }
    
    public void setUserEmail(String userEmail) {
        this.userEmail = userEmail;
    }
    
    public int getAttendeeCount() {
        return attendeeCount;
    }
    
    public void setAttendeeCount(int attendeeCount) {
        this.attendeeCount = attendeeCount;
    }
    
    @Override
    public String toString() {
        return "RSVP{" + "rsvpId=" + rsvpId + ", eventId=" + eventId + 
               ", userName=" + userName + ", userEmail=" + userEmail + 
               ", attendeeCount=" + attendeeCount + '}';
    }
}
