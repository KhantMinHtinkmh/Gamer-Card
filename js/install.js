const installButton = document.querySelector("#install");
const installNote = document.querySelector("#install-note");
let installPrompt = null;

window.addEventListener("beforeinstallprompt", (event) => {
  event.preventDefault();
  installPrompt = event;
});

installButton?.addEventListener("click", async () => {
  if (installPrompt) {
    try {
      installPrompt.prompt();
      const choice = await installPrompt.userChoice;
      installPrompt = null;
      if (choice.outcome === "accepted") {
        installButton.hidden = true;
        installNote?.classList.remove("is-on");
        return;
      }
    } catch {
      installPrompt = null;
    }
  }

  const installed = window.matchMedia("(display-mode: standalone)").matches || navigator.standalone;
  if (installed) {
    installButton.hidden = true;
    return;
  }

  installNote?.classList.add("is-on");
});

if ("serviceWorker" in navigator) {
  navigator.serviceWorker.register("/sw.js").catch(() => {});
}
