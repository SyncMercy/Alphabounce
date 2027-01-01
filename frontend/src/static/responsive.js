(function () {
    var DESIGN_WIDTH = 900;
    var DESIGN_HEIGHT = 540;
    var MARGIN_X = 12;
    var MARGIN_BOTTOM = 8;
    var MIN_SCALE = 0.3;
    var MAX_SCALE = 1.5;

    var root = document.documentElement;
    var frame = 0;

    function update() {
        frame = 0;
        var center = document.getElementById("center");
        var siteBg = document.getElementById("siteBg");
        if (!center || !siteBg) return;

        var viewportWidth = root.clientWidth;
        var viewportHeight = root.clientHeight;

        var below = 0;
        for (var el = siteBg.nextElementSibling; el && el.tagName !== "FOOTER"; el = el.nextElementSibling) {
            below += el.offsetHeight;
        }

        var scale = Math.min(
            (viewportWidth - 2 * MARGIN_X) / DESIGN_WIDTH,
            (viewportHeight - below - MARGIN_BOTTOM) / DESIGN_HEIGHT
        );
        if (!isFinite(scale) || scale <= 0) scale = 1;
        scale = Math.max(MIN_SCALE, Math.min(MAX_SCALE, scale));
        scale = Math.floor(scale * 1000) / 1000;

        root.style.setProperty("--ab-scale", String(scale));
        root.classList.toggle("ab-scaled", Math.abs(scale - 1) > 0.001);
        root.setAttribute("data-ab-scale", String(scale));
    }

    function schedule() {
        if (!frame) frame = window.requestAnimationFrame(update);
    }

    window.AlphabounceViewport = { update: update };

    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", update);
    } else {
        update();
    }
    window.addEventListener("load", update);
    window.addEventListener("resize", schedule);
    window.addEventListener("orientationchange", schedule);
    if (window.visualViewport) window.visualViewport.addEventListener("resize", schedule);
})();
