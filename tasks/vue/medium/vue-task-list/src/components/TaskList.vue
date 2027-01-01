<!-- Vue - Medium -->

<template>
  <div>
    <input v-model="newTask" placeholder="Add a new task" @keyup.enter="addTask" />
    <button @click="addTask">Add Task</button>

    <div>
      <button @click="filter = 'all'">All</button>
      <button @click="filter = 'completed'">Completed</button>
    </div>

    <ul>
      <li v-for="task in filteredTasks" :key="task.id">
        <label>
          <input type="checkbox" v-model="task.completed" />
          <span :style="{ textDecoration: task.completed ? 'line-through' : 'none' }">
            {{ task.name }}
          </span>
        </label>
      </li>
    </ul>

    <p>Total tasks: {{ tasks.length }}</p>
    <p>Completed tasks: {{ completedCount }}</p>
  </div>
</template>

<script>
export default {
  data() {
    return {
      newTask: "",
      tasks: [],
      filter: "all",
    };
  },
  computed: {
    filteredTasks() {
      if (this.filter === "completed") {
        return this.tasks.filter((task) => task.completed);
      }
      return this.tasks;
    },
    completedCount() {
      return this.tasks.filter((task) => task.completed).length;
    },
  },
  methods: {
    addTask() {
      const name = this.newTask.trim();
      if (!name) return;
      this.tasks.push({
        id: Date.now(),
        name,
        completed: false,
      });
      this.newTask = "";
    },
  },
};
</script>
