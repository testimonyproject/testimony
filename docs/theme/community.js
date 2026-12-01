// Testimony: the community links, set at the top of every page.
//
// mdBook runs this on every page (book.toml, additional-js). It puts one
// button per link at the start of the menu bar's right-hand group, beside
// print and the GitHub mark, so the links stay in view as the bar does.
// Add a channel by adding a line to LINKS; the styling is in testimony.css.
(function () {
  "use strict";

  var LINKS = [
    { label: "Discord", title: "Talk with readers and contributors on Discord",
      href: "https://discord.gg/fHZwcq58b8" },
    { label: "YouTube", title: "Watch the Testimony channel on YouTube",
      href: "https://www.youtube.com/@testimony-project" },
  ];

  function addLinks() {
    var bar = document.querySelector("#menu-bar .right-buttons");
    if (!bar || bar.querySelector(".testimony-community")) return;
    var group = document.createElement("span");
    group.className = "testimony-community";
    LINKS.forEach(function (link) {
      var a = document.createElement("a");
      a.className = "testimony-community-link";
      a.href = link.href;
      a.title = link.title;
      a.target = "_blank";
      a.rel = "noopener";
      a.textContent = link.label;
      group.appendChild(a);
    });
    bar.insertBefore(group, bar.firstChild);
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", addLinks);
  } else {
    addLinks();
  }
})();
