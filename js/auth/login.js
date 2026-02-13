import { signIn } from "/js/auth/auth.js";

export function initLoginForm() {
	const form = document.querySelector("#loginForm");
	const emailInput = document.querySelector("#email");
	const passwordInput = document.querySelector("#password");
	const messageE1 = document.querySelector("#message");
	const loginBtn = document.querySelector("#loginBtn");

	if (!form) return;

	form.addEventListener("submit", async (e) => {
		e.preventDefault();

		messageE1.textContent = "";
		loginBtn.disabled = true;
		loginBtn.textContent = "Signing in...";

		const email = emailInput.value.trim();
		const password = passwordInput.value;

		const { data, error } = await signIn(email, password);

		if (error) {
			messageE1.textContent = error.message;
			loginBtn.disabled = false;
			loginBtn.textContent = "Sign in";
			console.error(error);
			return;
		}

		messageE1.textContent = "Signed in!";
		console.log("session:", data.session);
		window.location.href = "/index.html";
	});
}
