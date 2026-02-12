package com.grownited.controller;


import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.grownited.entity.ModulesEntity;
import com.grownited.entity.ProjectsEntity;
import com.grownited.repository.ModulesRepository;
import com.grownited.repository.ProjectsRepository;

@Controller
public class NewModuleController{
	
	@Autowired
	ProjectsRepository projectsRepository;
	
	@Autowired
	ModulesRepository modulesRepository;
	
	@GetMapping("newmodule")
	public String newmodule(Model model) {
		
	List<ProjectsEntity> allProject= projectsRepository.findAll();
	model.addAttribute("allProject",allProject);
	return"NewModule";
	}
	
	@PostMapping("saveModule")
	public String saveModule(ModulesEntity modulesEntity) {
		modulesRepository.save(modulesEntity);
		return "redirect:/listmodule";
	}
	
	@GetMapping("listmodule")
	public String listmodule(Model model) {	
		 
		List<ModulesEntity> moduleList = modulesRepository.findAll();
		model.addAttribute("moduleList",moduleList);
		
		return "ListModule";
	}
	
	@GetMapping("deletemodule")
	public String deletemodule(Integer moduleId) {
	    modulesRepository.deleteById(moduleId);
	    return "redirect:/listmodule";
	}
}
