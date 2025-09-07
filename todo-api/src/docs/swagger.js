// src/docs/swagger.js
const swaggerJsdoc = require("swagger-jsdoc");

const options = {
  definition: {
    openapi: "3.0.0",
    info: {
      title: "ToDo API (clean)",
      version: "1.0.0",
      description: "A small ToDo API with clean structure and Swagger",
    },
    servers: [{ url: "http://localhost:3000" }],
    components: {
      schemas: {
        Task: {
          type: "object",
          properties: {
            id: { type: "string", example: "uuid-v4" },
            title: { type: "string", example: "Learn Flutter" },
            taskContent: { type: "string", example: "Build a simple mobile app" },
            status: { type: "string", enum: ["pending", "completed"], example: "pending" },
            deadline: { type: "string", format: "date-time", example: "2025-09-10T23:59:59.000Z" },
            createdAt: { type: "string", format: "date-time" },
            updatedAt: { type: "string", format: "date-time" },
          },
        },
        NewTask: {
          type: "object",
          required: ["title"],
          properties: {
            title: { type: "string", example: "Learn Flutter" },
            taskContent: { type: "string", example: "Do chapter 1 exercises" },
            deadline: { type: "string", format: "date-time", example: "2025-09-10T23:59:59.000Z" },
          },
        },
        UpdateTask: {
          type: "object",
          properties: {
            title: { type: "string", example: "Learn Dart" },
            taskContent: { type: "string", example: "Do chapter 2 exercises" },
            status: { type: "string", enum: ["pending", "completed"] },
            deadline: { type: "string", format: "date-time" },
          },
        },
      },
    },
  },
  apis: ["./src/routes/*.js"],
};

const swaggerSpec = swaggerJsdoc(options);

module.exports = swaggerSpec;   // ✅ just export the spec
