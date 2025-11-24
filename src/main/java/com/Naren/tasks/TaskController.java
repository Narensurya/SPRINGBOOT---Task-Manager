package com.Naren.tasks;

import org.slf4j.Logger;

import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;



@Controller
public class TaskController {
    private static final Logger log = LoggerFactory.getLogger(TaskController.class);  
    private final TaskRepo taskRepo;  
    public TaskController(TaskRepo taskRepo) {
        this.taskRepo = taskRepo;
    }
    @GetMapping("/")
    public String index (Model model){
        model.addAttribute("tasks", taskRepo.findAll());     
        return "index";
    }
    @PostMapping("/add-task")
    public String addtask(@RequestParam("title") String description,Model model){ 
        Task newTask = new Task( description.trim());
        taskRepo.create(newTask);
        model.addAttribute("task", newTask);
        return "task-row";

    }
    @DeleteMapping("/tasks/{id}")
    @ResponseBody
    public String deleteTask(@PathVariable String id, Model model) {
        log.info("Deleting task with id: {}", id);
        taskRepo.remove(id);
        return "";
    }
}
    

