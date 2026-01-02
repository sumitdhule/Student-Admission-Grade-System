package com.student.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class StudentController {
	
	@GetMapping("/admissionForm")
	public String showForm(){
		return "admission-form";
	}
	@PostMapping("/submitAdmission")
	public String submitForm(
	        @RequestParam String name,
	        @RequestParam int rollNo,
	        @RequestParam int marks1,
	        @RequestParam int marks2,
	        @RequestParam int marks3,
	        Model model) {

	    int total = marks1 + marks2 + marks3;
	    double percentage = total / 3.0;

	    String grade;
	    if (percentage >= 75) grade = "Excellent";
	    else if (percentage >= 60) grade = "Good";
	    else if (percentage >= 40) grade = "Average";
	    else grade = "Fail";

	    model.addAttribute("name", name);
	    model.addAttribute("rollNo", rollNo);
	    model.addAttribute("total", total);
	    model.addAttribute("percentage", percentage);
	    model.addAttribute("grade", grade);

	    return "admission-success";
	}
 
}
