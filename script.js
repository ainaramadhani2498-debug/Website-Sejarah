/**
 * Menandai tautan navigasi yang sesuai dengan halaman aktif (multi-halaman).
 */
(function () {
  let leaf = window.location.pathname.split("/").pop();
  if (!leaf || leaf === "") leaf = "index.html";
  const page = leaf.toLowerCase();
  document.querySelectorAll(".toc a[href]").forEach((link) => {
    const target = link.getAttribute("href").split("/").pop().toLowerCase();
    if (target === page) {
      link.setAttribute("aria-current", "page");
      link.classList.add("toc-link-active");
    }
  });
})();
