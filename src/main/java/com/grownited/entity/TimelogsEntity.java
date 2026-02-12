package com.grownited.entity;

import java.sql.Date;
import java.time.DateTimeException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "timelogs")
public class TimelogsEntity {
	
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Integer timelogId;
	private Integer taskId;
	private Integer devloperId;
	private LocalDateTime timelogStart;
	private LocalDateTime timelogEnd;
	private Integer totalminutes;
	private Boolean approvalStatus; //Approved/Rejected
	public Integer getTimelogId() {
		return timelogId;
	}
	public void setTimelogId(Integer timelogId) {
		this.timelogId = timelogId;
	}
	public Integer getTaskId() {
		return taskId;
	}
	public void setTaskId(Integer taskId) {
		this.taskId = taskId;
	}
	public Integer getDevloperId() {
		return devloperId;
	}
	public void setDevloperId(Integer devloperId) {
		this.devloperId = devloperId;
	}
	public LocalDateTime getTimelogStart() {
		return timelogStart;
	}
	public void setTimelogStart(LocalDateTime timelogStart) {
		this.timelogStart = timelogStart;
	}
	public LocalDateTime getTimelogEnd() {
		return timelogEnd;
	}
	public void setTimelogEnd(LocalDateTime timelogEnd) {
		this.timelogEnd = timelogEnd;
	}
	public Integer getTotalminutes() {
		return totalminutes;
	}
	public void setTotalminutes(Integer totalminutes) {
		this.totalminutes = totalminutes;
	}
	public Boolean getApprovalStatus() {
		return approvalStatus;
	}
	public void setApprovalStatus(Boolean approvalStatus) {
		this.approvalStatus = approvalStatus;
	}
	

}
