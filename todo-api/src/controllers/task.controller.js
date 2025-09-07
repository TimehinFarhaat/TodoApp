const tasksService = require('../services/tasks.service');

async function list(req,res) {
  const data = await tasksService.list();
  res.json(data);
}

async function get(req, res) {
  const { id } = req.params;
  const task = await tasksService.getById(id);
  if (!task) return res.status(404).json({ message: 'Task not found' });
  res.json(task);
}

async function create(req, res) {
  const { title, taskContent, deadline } = req.body;
  const task =await tasksService.create({ title, taskContent, deadline });
  res.status(201).json(task);
}

async function update(req, res) {
  const { id } = req.params;
  const updated = await tasksService.update(id, req.body);
  if (!updated) return res.status(404).json({ message: 'Task not found' });
  res.json(updated);
}

async function remove(req, res) {
  const { id } = req.params;
  try {
    const deleted = await tasksService.remove(id);
    if (!deleted) return res.status(404).json({ message: "Task not found" });

    res.json({ message: "Deleted successfully" });
  } catch (err) {
    res.status(err.status || 500).json({ message: err.message });
  }
}


module.exports = { list, get, create, update, remove };
