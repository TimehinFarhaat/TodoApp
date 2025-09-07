const fs = require("fs");
const path = require("path");

const filePath = path.join(__dirname, "../data/task.data.js");

function saveTasks(tasks) {
  
  const content = `const tasks = ${JSON.stringify(tasks, null, 2)};\n\nmodule.exports = tasks;`;
  fs.writeFileSync(filePath, content, "utf-8");
}

module.exports = { saveTasks };
