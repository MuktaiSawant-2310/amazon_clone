package com.example.demo.Entity;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import lombok.Data;

@Entity
@Data
public class User {

	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private Long login_id;
	
	private String fullName;
	private String email;
	private String password;
	public User() {
		super();
		// TODO Auto-generated constructor stub
	}
	public User(Long login_id, String fullName, String email, String password) {
		super();
		this.login_id = login_id;
		this.fullName = fullName;
		this.email = email;
		this.password = password;
	}
	public Long getLogin_id() {
		return login_id;
	}
	public void setLogin_id(Long login_id) {
		this.login_id = login_id;
	}
	public String getFullName() {
		return fullName;
	}
	public void setFullName(String fullName) {
		this.fullName = fullName;
	}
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
	@Override
	public String toString() {
		return "User [login_id=" + login_id + ", fullName=" + fullName + ", email=" + email + ", password=" + password
				+ "]";
	}
	
	
	
	
}
