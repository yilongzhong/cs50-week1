const form = document.querySelector("#add-form");
const input = document.querySelector("#task-input");
const list = document.querySelector("#task-list");

let tasks = JSON.parse(localStorage.getItem("tasks")) || [];

function render() {
    list.innerHTML = "";

    tasks.forEach((task, index) => {
        const li = document.createElement("li");
        if (task.done) {
            li.classList.add("done");
        }

        li.textContent = task.text;

        const deleteBtn = document.createElement("button");
        deleteBtn.textContent = "Delete";
        deleteBtn.className = "delete";
        deleteBtn.addEventListener("click", () => {
            tasks.splice(index, 1);
            save();
            render();
        });

        li.addEventListener("click", () => {
            tasks[index].done = !tasks[index].done;
            save();
            render();
        });

        li.appendChild(deleteBtn);
        list.appendChild(li);
    });
}

function save() {
    localStorage.setItem("tasks", JSON.stringify(tasks));
}

form.addEventListener("submit", (e) => {
    e.preventDefault();

    const text = input.value.trim();
    if (!text) return;

    tasks.push({ text, done: false });
    input.value = "";
    save();
    render();
});

render();
