// src/routes/task.route.js
const express = require("express");
const router = express.Router();
const controller = require("../controllers/task.controller");
const validate = require("../middleware/validate");
const { createTaskSchema, updateTaskSchema } = require("../validators/task.validator");

/**
 * @openapi
 * /api/tasks:
 *   get:
 *     summary: List all tasks
 *     responses:
 *       200:
 *         description: Array of tasks
 *         content:
 *           application/json:
 *             schema:
 *               type: array
 *               items:
 *                 $ref: '#/components/schemas/Task'
 *
 *   post:
 *     summary: Create a new task
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             $ref: '#/components/schemas/NewTask'
 *     responses:
 *       201:
 *         description: The created task
 *         content:
 *           application/json:
 *             schema:
 *               $ref: '#/components/schemas/Task'
 */
router.get("/", controller.list);
router.post("/", validate(createTaskSchema), controller.create);

/**
 * @openapi
 * /api/tasks/{id}:
 *   get:
 *     summary: Get a task by ID
 *     parameters:
 *       - in: path
 *         name: id
 *         schema:
 *           type: string
 *         required: true
 *         description: UUID of the task
 *     responses:
 *       200:
 *         description: Task found
 *         content:
 *           application/json:
 *             schema:
 *               $ref: '#/components/schemas/Task'
 *       404:
 *         description: Task not found
 *
 *   put:
 *     summary: Update a task
 *     parameters:
 *       - in: path
 *         name: id
 *         schema:
 *           type: string
 *         required: true
 *         description: UUID of the task
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             $ref: '#/components/schemas/UpdateTask'
 *     responses:
 *       200:
 *         description: Updated task
 *         content:
 *           application/json:
 *             schema:
 *               $ref: '#/components/schemas/Task'
 *       404:
 *         description: Task not found
 *
 *   delete:
 *     summary: Delete a task (only if completed)
 *     parameters:
 *       - in: path
 *         name: id
 *         schema:
 *           type: string
 *         required: true
 *         description: UUID of the task
 *     responses:
 *       200:
 *         description: Task deleted
 *       400:
 *         description: Cannot delete a pending task
 *       404:
 *         description: Task not found
 */
router.get("/:id", controller.get);
router.put("/:id", validate(updateTaskSchema), controller.update);
router.delete("/:id", controller.remove);

module.exports = router;
