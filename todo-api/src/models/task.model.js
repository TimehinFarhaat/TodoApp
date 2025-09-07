
// src/models/task.model.js
class Task {
  constructor({ id, title, taskContent, status, deadline, createdAt, updatedAt }) {
    this.id = id;
    this.title = title;
    this.taskContent = taskContent || "";
    this.status = status || "pending"; 
    this.deadline = deadline || null;
    this.createdAt = createdAt || new Date();
    this.updatedAt = updatedAt || new Date();
  }
}




module.exports = Task;
