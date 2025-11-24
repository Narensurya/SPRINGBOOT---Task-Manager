package com.Naren.tasks;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Repository;

import jakarta.annotation.PostConstruct;

@Repository

public class TaskRepo {
    private final List<Task> tasks = new ArrayList<>();

    public TaskRepo() {
        }

    public List<Task> findAll() {
        return tasks;
    }

    public void create(Task task) {
        tasks.add(task);
    }

    public boolean remove(String id) {
        return tasks.removeIf(task -> task.getId().equals(id));
    }

   @PostConstruct
private void init() {
    tasks.addAll(List.of(
        new Task("Complete project proposal"),
        new Task("Review code changes"),
        new Task("Attend team meeting"),
        new Task("Update documentation"),
        new Task("Fix reported bugs"),
        new Task("Prepare presentation slides"),
        new Task("Respond to client emails"),
        new Task("Run unit tests"),
        new Task("Refactor legacy code"),
        new Task("Plan next sprint")
    ));
}
}
