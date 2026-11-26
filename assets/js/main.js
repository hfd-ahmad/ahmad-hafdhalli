/* Shared behaviour for every page. Content comes from config.js (window.CONFIG). */
(function () {
  "use strict";
  var C = window.CONFIG || {};

  function el(tag, attrs, children) {
    var n = document.createElement(tag);
    if (attrs) Object.keys(attrs).forEach(function (k) {
      if (k === "text") n.textContent = attrs[k];
      else if (k === "className") n.className = attrs[k];
      else n.setAttribute(k, attrs[k]);
    });
    (children || []).forEach(function (c) { if (c) n.appendChild(c); });
    return n;
  }
  function filled(v) { return typeof v === "string" && v.trim() !== ""; }

  /* ---- UVP (single source: config.js) ---- */
  document.querySelectorAll("[data-uvp]").forEach(function (n) { n.textContent = C.uvp || ""; });

  /* ---- LinkedIn links ---- */
  document.querySelectorAll("[data-linkedin]").forEach(function (a) { if (C.linkedin) a.href = C.linkedin; });
  document.querySelectorAll("[data-email]").forEach(function (a) {
    if (C.email) { a.href = "mailto:" + C.email; if (!a.textContent.trim()) a.textContent = C.email; }
  });

  /* ---- Mobile navigation ---- */
  var toggle = document.querySelector(".nav-toggle");
  var nav = document.querySelector(".main-nav");
  if (toggle && nav) toggle.addEventListener("click", function () {
    var open = nav.classList.toggle("open");
    toggle.setAttribute("aria-expanded", open ? "true" : "false");
  });

  /* ---- Pitch video (Welcome) ---- */
  function youtubeId(url) {
    var m = url.match(/(?:youtu\.be\/|youtube(?:-nocookie)?\.com\/(?:watch\?(?:.*&)?v=|embed\/|shorts\/|live\/|v\/))([A-Za-z0-9_-]{11})/);
    return m ? m[1] : null;
  }
  var pitch = document.getElementById("pitch");
  if (pitch) {
    var v = (C.pitchVideo || "").trim();
    if (v) {
      var box = document.getElementById("pitch-player");
      var link = document.getElementById("pitch-link");
      var id = youtubeId(v);
      if (id) {
        box.appendChild(el("iframe", {
          src: "https://www.youtube-nocookie.com/embed/" + id + "?rel=0",
          title: "My 3-minute pitch video",
          allow: "accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share",
          allowfullscreen: "", loading: "lazy", referrerpolicy: "strict-origin-when-cross-origin"
        }));
        link.href = "https://www.youtube.com/watch?v=" + id;
      } else {
        var video = el("video", { controls: "", preload: "metadata", playsinline: "" });
        video.appendChild(el("source", { src: v, type: "video/mp4" }));
        box.appendChild(video);
        link.href = v;
      }
      pitch.hidden = false;
    }
  }

  /* ---- Inspirations (Career) ---- */
  function initials(name) {
    return name.split(/[\s-]+/).filter(Boolean).slice(0, 2).map(function (w) { return w[0].toUpperCase(); }).join("");
  }
  var inspBox = document.getElementById("inspirations");
  if (inspBox) {
    [C.inspiration1, C.inspiration2].forEach(function (p) {
      if (!p || !filled(p.name)) return;
      var avatarInner = filled(p.photo)
        ? el("img", { src: p.photo, alt: "Profile photo of " + p.name, width: "120", height: "120", loading: "lazy" })
        : el("span", { className: "initials", "aria-hidden": "true", text: initials(p.name) });
      var avatar = filled(p.linkedin)
        ? el("a", { className: "avatar", href: p.linkedin, target: "_blank", rel: "noopener noreferrer",
                    "aria-label": "Open the LinkedIn profile of " + p.name + " (new tab)" }, [avatarInner])
        : el("span", { className: "avatar" }, [avatarInner]);
      var roleText = [p.role, p.company].filter(filled).join(" · ");
      var card = el("article", { className: "card insp" }, [
        avatar,
        el("h3", { text: p.name }),
        filled(roleText) ? el("p", { className: "role", text: roleText }) : null,
        filled(p.why) ? el("p", { className: "why", text: "Why this person inspires me: " + p.why }) : null,
        filled(p.linkedin) ? el("a", { className: "btn", href: p.linkedin, target: "_blank", rel: "noopener noreferrer", text: "LinkedIn profile" }) : null
      ]);
      inspBox.appendChild(card);
    });
    if (!inspBox.children.length) inspBox.closest("section").hidden = true;
  }

  /* ---- Civic engagement ---- */
  var ce = document.getElementById("ce-content");
  if (ce && C.civicEngagement) {
    var E = C.civicEngagement;
    if (filled(E.intro)) ce.appendChild(el("p", { className: "lead", text: E.intro }));
    if (filled(E.totalHours)) ce.appendChild(el("p", {}, [el("span", { className: "ce-total", text: "Civic engagement hours: " + E.totalHours })]));
    var grid = el("div", { className: "grid grid-2" });
    (E.activities || []).forEach(function (a) {
      if (!filled(a.organisation)) return;
      var meta = [a.role, a.dates, filled(a.hours) ? a.hours + " h" : ""].filter(filled).join(" · ");
      var ul = el("ul");
      (a.actions || []).forEach(function (t) { ul.appendChild(el("li", { text: t })); });
      grid.appendChild(el("article", { className: "card ce-activity" }, [
        el("h3", { text: a.organisation }),
        el("p", { className: "meta", text: meta }),
        el("h4", { text: "What I did" }), ul,
        filled(a.learnt) ? el("div", { className: "says" }, [el("strong", { text: "What I learnt: " }), document.createTextNode(a.learnt)]) : null
      ]));
    });
    ce.appendChild(grid);
  }

  /* ---- Every external link opens in a new tab ---- */
  document.querySelectorAll('a[href^="http"]').forEach(function (a) {
    a.setAttribute("target", "_blank");
    a.setAttribute("rel", "noopener noreferrer");
  });

  var y = document.getElementById("year");
  if (y) y.textContent = "2026-2027";
})();
