const { v4: uuidv4 } = require("uuid");
const Task = require("../models/task.model");
let tasks = require("../data/task.data"); // mutable
const { saveTasks } = require("../utils/file.util");

function list() {
  return tasks.slice().sort((a, b) => new Date(b.createdAt) - new Date(a.createdAt));
}

function getById(id) {
  return tasks.find((t) => t.id === id) || null;
}

function create({ title, taskContent, deadline }) {
  const task = new Task({
    id: uuidv4(),
    title: title.trim(),
    taskContent: taskContent?.trim() || "",
    status: "pending",
    deadline: deadline ? new Date(deadline) : null,
    createdAt: new Date(),
    updatedAt: new Date(),
  });

  tasks.push(task);
  saveTasks(tasks); 
  return task;
}

function update(id, updates) {
  const idx = tasks.findIndex((t) => t.id === id);
  if (idx === -1) return null;

  const task = tasks[idx];
  if (updates.title !== undefined) task.title = updates.title.trim();
  if (updates.taskContent !== undefined) task.taskContent = updates.taskContent.trim();
  if (updates.status !== undefined && ["pending", "completed"].includes(updates.status)) {
    task.status = updates.status;
  }
  if (updates.deadline !== undefined) task.deadline = new Date(updates.deadline);

  task.updatedAt = new Date();
  saveTasks(tasks);
  return task;
}

function remove(id) {
  const idx = tasks.findIndex((t) => t.id === id);
  if (idx === -1) return null;

  if (tasks[idx].status !== "completed") {
    const err = new Error("Cannot delete a task unless it is completed.");
    err.status = 400;
    throw err;
  }

  const [deleted] = tasks.splice(idx, 1);
  saveTasks(tasks);
  return deleted;
}

module.exports = { list, getById, create, update, remove };
