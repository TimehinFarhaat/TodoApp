const Joi = require('joi');

const createTaskSchema = Joi.object({
  title: Joi.string().trim().min(1).max(300).required(),
  taskContent: Joi.string().trim().optional(),
  deadline: Joi.date().iso().optional()
});

const updateTaskSchema = Joi.object({
  title: Joi.string().trim().min(1).max(300).optional(),
  taskContent: Joi.string().trim().optional(),
  status: Joi.string().valid('pending', 'completed').optional(),
  deadline: Joi.date().iso().optional()
}).or('title', 'taskContent', 'status', 'deadline'); // at least one must exist

module.exports = {
  createTaskSchema,
  updateTaskSchema,
};
