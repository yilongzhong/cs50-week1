const btn = document.querySelector("#theme-btn");

if (btn) {
    btn.addEventListener("click", () => {
        document.body.classList.toggle("dark");
    });
}
