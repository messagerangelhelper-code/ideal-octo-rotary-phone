/* AnswerPro chat bubble. Add to any website:
   <script src="https://answerpro.onrender.com/widget.js" data-business="YOUR-ID" data-color="#2563eb" async></script> */
(function () {
  var me = document.currentScript || document.querySelector('script[src*="widget.js"][data-business]');
  if (!me || window.__answerpro) return;
  window.__answerpro = true;
  var bid = me.getAttribute("data-business") || "";
  var base = me.src.replace(/\/widget\.js.*$/, "");

  function build(color) {
    var btn = document.createElement("button");
    btn.setAttribute("aria-label", "Chat with us");
    btn.innerHTML = '<svg width="28" height="28" viewBox="0 0 24 24" fill="#fff"><path d="M4 4h16a2 2 0 0 1 2 2v10a2 2 0 0 1-2 2H8l-4 4V6a2 2 0 0 1 2-2z"/></svg>';
    btn.style.cssText = "position:fixed;right:18px;bottom:18px;width:60px;height:60px;border-radius:50%;border:0;cursor:pointer;z-index:2147483646;box-shadow:0 6px 20px rgba(0,0,0,.25);display:flex;align-items:center;justify-content:center;background:" + color;
    var frame = document.createElement("iframe");
    frame.title = "Chat";
    frame.style.cssText = "position:fixed;right:18px;bottom:90px;width:370px;max-width:calc(100vw - 24px);height:560px;max-height:calc(100vh - 110px);border:0;border-radius:16px;box-shadow:0 10px 40px rgba(0,0,0,.25);z-index:2147483647;display:none;background:#fff";
    var loaded = false;
    function toggle(open) {
      if (open && !loaded) { frame.src = base + "/chat.html?embed=1&b=" + encodeURIComponent(bid); loaded = true; }
      frame.style.display = open ? "block" : "none";
    }
    btn.onclick = function () { toggle(frame.style.display === "none"); };
    window.addEventListener("message", function (e) { if (e.origin === base && e.data === "answerpro-close") toggle(false); });
    document.body.appendChild(frame);
    document.body.appendChild(btn);
  }

  function start() {
    var c = me.getAttribute("data-color") || "";
    build(/^#[0-9a-fA-F]{6}$/.test(c) ? c : "#2563eb");
  }
  if (document.body) start(); else document.addEventListener("DOMContentLoaded", start);
})();
