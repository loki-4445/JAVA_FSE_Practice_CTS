package com.lorryload.lorryload_backend.dto;
import lombok.Data;
import lombok.Getter;
import lombok.Setter;

@Data
@Getter
@Setter
public class RegisterRequest {
    private String email;
    private String password;
    private String name;
    private long phone;
    private String role; // e.g., ADMIN or USER
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getRole() {
		return role;
	}
	public void setRole(String role) {
		this.role = role;
	}
	
	public void setName(String name) {
		this.name = name;
	}
	public String getName() {
		// TODO Auto-generated method stub
		return name;
	}
	public long setPhone() {
		// TODO Auto-generated method stub
		return phone;
	}
	public Long getPhone() {
		// TODO Auto-generated method stub
		return phone;
	}
	
	
}
