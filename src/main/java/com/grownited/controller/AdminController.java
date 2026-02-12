package com.grownited.controller;

import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.grownited.entity.DevloperEntity;
import com.grownited.entity.ProjectsEntity;
import com.grownited.repository.DevloperRepository;
import com.grownited.repository.ProjectsRepository;



@Controller
public class AdminController {
	

	@GetMapping(value =  {"admin-dashboard","/"})
	public String adminDashboard() {
		return "AdminDashboard";
	}
	
	@GetMapping("newproject")
	public String newCategory() {
		return "NewProject";
	}
	
	
	////project save and list
	@Autowired
	ProjectsRepository projectsRepository;
	
	@Autowired
	DevloperRepository devloperRepository;
	
	@PostMapping("saveProject")
	public String saveDevloper(ProjectsEntity projectsEntity) {
	
		projectsRepository.save(projectsEntity);
		projectsEntity.setProjectCreatedAt(LocalDate.now());
	
	return "redirect:/admin-dashboard";
	
	}	
	
	@GetMapping("listprojects")
	public String listprojects(Model model) {
		 
		List<ProjectsEntity> projectList = projectsRepository.findAll();
		model.addAttribute("projectList",projectList);//
		
		return "ListProjects";
		
	}
		
	
    //devloperlist
 	
	@GetMapping("listDevloper")
	public String listCategory(Model model) {
		 
		List<DevloperEntity> devloperList = devloperRepository.findAll();
		model.addAttribute("devloperList",devloperList);//
		
		return "ListDevloper";
	}
	
	@GetMapping("deleteDeveloper")
	public String deleteDeveloper(@RequestParam("id") Integer id) {

	    devloperRepository.deleteById(id);

	    return "redirect:/listDevloper";
	}

	
}

