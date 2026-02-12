package com.grownited.controller;

import java.time.LocalDate;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.grownited.entity.DevloperEntity;
import com.grownited.repository.DevloperRepository;

@Controller
public class AddDevloper {

	@Autowired
	DevloperRepository devloperRepository;
	
	@GetMapping("/devloper")
	public String newCategory() {
		return "AddDevloper";
	}

	@PostMapping("saveDeveloper")
		public String saveDevloper(DevloperEntity devloperEntity) {
		
		devloperEntity.setRole("Devloper");
		devloperEntity.setActive(true);
		devloperEntity.setCreatedAt(LocalDate.now());
		
		devloperRepository.save(devloperEntity);
		
		return "Login";
	}
	@GetMapping("/login")
	public String openLoginPage() {
		return "Login";
	}

	@GetMapping("/forgetpassword")
	public String openForgetPassword() {
		return "ForgetPassword";
	}
	
}
