package com.fleetdata.model;

import java.io.Serializable;

/**
 * JavaBean für ${sessionScope.currentUser} (Getter → EL-Property).
 * Im Blogbeitrag vorausgesetzt (aus Tag 6), dort nicht abgedruckt.
 */
public class User implements Serializable {

    private static final long serialVersionUID = 1L;

    private long id;
    private String username;
    private String email;
    private String role;
    private String avatarUrl;

    public User() {
    }

    public User(long id, String username, String email, String role, String avatarUrl) {
        this.id = id;
        this.username = username;
        this.email = email;
        this.role = role;
        this.avatarUrl = avatarUrl;
    }

    public long getId() { return id; }
    public void setId(long id) { this.id = id; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public String getAvatarUrl() { return avatarUrl; }
    public void setAvatarUrl(String avatarUrl) { this.avatarUrl = avatarUrl; }
}
