package com.grownited.entity;

import java.sql.Date;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "modules")
public class ModulesEntity {

		@Id
		@GeneratedValue(strategy = GenerationType.IDENTITY)
		private Integer moduleId;
		private Integer projectId;
		private String moduleName;
		private String moduleDetail;
		private Date moduleStart;
		private Date moduleEnd;
		private Boolean moduleStatus;  //IN_PROGRESS / DONE
	public Integer getModuleId() {
		return moduleId;
	}
	public void setModuleId(Integer moduleId) {
		this.moduleId = moduleId;
	}
	public Integer getProjectId() {
		return projectId;
	}
	public void setProjectId(Integer projectId) {
		this.projectId = projectId;
	}
	public String getModuleName() {
		return moduleName;
	}
	public void setModuleName(String moduleName) {
		this.moduleName = moduleName;
	}
	public String getModuleDetail() {
		return moduleDetail;
	}
	public void setModuleDetail(String moduleDetail) {
		this.moduleDetail = moduleDetail;
	}
	public Date getModuleStart() {
		return moduleStart;
	}
	public void setModuleStart(Date moduleStart) {
		this.moduleStart = moduleStart;
	}
	public Date getModuleEnd() {
		return moduleEnd;
	}
	public void setModuleEnd(Date moduleEnd) {
		this.moduleEnd = moduleEnd;
	}
	public Boolean getModuleStatus() {
		return moduleStatus;
	}
	public void setModuleStatus(Boolean moduleStatus) {
		this.moduleStatus = moduleStatus;
	}
	

}
