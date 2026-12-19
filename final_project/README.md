# My Study Tracker

## Video Demo
https://youtu.be/your-video-link-here

## Description

My Study Tracker is a web application designed to help students and learners organize their study tasks and track their course progress over time. The main goal of this project is to provide a simple and accessible tool that makes it easy for users to write down what they need to study, mark completed tasks, and remove tasks that are no longer relevant. The application is built entirely with front-end technologies, making it lightweight and easy to run in any modern web browser without requiring a server or external database.

The user interface is implemented using HTML and CSS. HTML provides the structure of the page, including the header, the form for entering new tasks, and the list where tasks are displayed. CSS is used to create a clean and readable layout with a centered container, a clear header, styled buttons, and distinct visual states for completed tasks. The design is intentionally simple so that users can focus on their tasks rather than navigating a complex interface.

The interactive behavior of the application is implemented in JavaScript. When the user submits a new task, JavaScript prevents the default form submission, validates the input, creates a new task object, and updates the task list. Each task can be clicked to toggle its completion status, which changes how the task is displayed. Each task also has a delete button that removes the task from the list. All changes are saved to the browser's localStorage, allowing the task list to persist even after the page is refreshed or the browser is closed.

This project demonstrates several important web development concepts, including DOM manipulation, event handling, form validation, dynamic rendering, and client-side data persistence. It also shows how HTML, CSS, and JavaScript work together to create an interactive user experience.

The project also includes a simple, responsive design that works on both desktop and mobile devices. The layout uses flexbox and spacing to keep the interface organized, while colors and typography are chosen to make the page easy to read. The form includes validation so that empty tasks cannot be added, improving the overall user experience and data quality.

In addition to basic task management, the application encourages good study habits by allowing users to mark tasks as completed and visually distinguish completed tasks from remaining ones. This helps users track their progress at a glance and stay motivated. Because all data is stored locally in the browser, users can use the application privately without creating an account or sharing personal information.

The application is easy to extend in the future. Possible improvements include adding due dates, categories, search and filtering, dark mode, progress statistics, and exporting or importing task lists. Because the code is organized into separate HTML, CSS, and JavaScript files, it is straightforward to modify the user interface or add new features without rewriting the entire project.

## How to Run
Open `index.html` in any modern web browser. Enter a task in the input field and press Add. Click a task to mark it as done, or click Delete to remove it.
