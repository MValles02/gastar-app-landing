// The scroll reveal and the import rails. The page is complete without this file.
/* global document, window, IntersectionObserver */
(function () {
  var root = document.documentElement;
  var reduce = window.matchMedia("(prefers-reduced-motion: reduce)");
  // Set here, not inline, so a page whose script fails to load keeps every reveal visible.
  root.classList.add("js");

  var items = document.querySelectorAll("[data-reveal]");
  if (!("IntersectionObserver" in window) || reduce.matches) {
    items.forEach(function (el) {
      el.classList.add("is-in");
    });
    return;
  }

  // Reveal once on entering the viewport; CSS hides [data-reveal] only under .js.
  var reveal = new IntersectionObserver(
    function (entries) {
      entries.forEach(function (e) {
        if (e.isIntersecting) {
          e.target.classList.add("is-in");
          reveal.unobserve(e.target);
        }
      });
    },
    { rootMargin: "0px 0px -12% 0px" },
  );
  items.forEach(function (el) {
    reveal.observe(el);
  });

  // The rails run only while the flow is on screen.
  var live = new IntersectionObserver(function (entries) {
    entries.forEach(function (e) {
      e.target.classList.toggle("is-live", e.isIntersecting);
    });
  });
  document.querySelectorAll(".flow").forEach(function (el) {
    live.observe(el);
  });
})();
