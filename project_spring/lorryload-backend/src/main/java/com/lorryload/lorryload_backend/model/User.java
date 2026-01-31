package com.lorryload.lorryload_backend.model;
import jakarta.persistence.*;
import lombok.*;


@Entity
@Table(name="users")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class User {
@Id
@GeneratedValue(strategy=GenerationType.IDENTITY)
private Long id;
private String name;
@Column(unique=true)
private String email;
private String password;
@Column(nullable = true)
private Long phone;

@Enumerated(EnumType.STRING)
private Role role;
private boolean active=true;
public Long getId() {
	return id;
}
public String getEmail() {
	return name;
}
public void setId(Long id) {
	this.id=id;
}
public void setEmail(String email) {
	this.email=email;
}
public String getName() {
	return name;
}
public void setName(String name) {
	this.name=name;
}
public void setPassword(String password) {
	this.password=password;
}
public String getPassword() {
	return password;
}
public Long getPhone() {
	return phone;
}
public void setPhone(Long phone) {
	this.phone = phone;
}
public Role getRole() {
	return role;
}
public void setRole(Role role) {
	this.role = role;
}
}
