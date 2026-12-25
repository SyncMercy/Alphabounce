// Scales the fixed 900x540 game window (#center) to fit the browser viewport.
//
// The layout is scaled with CSS "zoom" rather than a transform or a canvas
// resize: zoom changes the layout size (so the footer flows below the scaled
// window instead of being overlapped) and keeps getBoundingClientRect() in
// sync with what is drawn. PixiJS maps pointer positions with
// getBoundingClientRect() and the canvas backing-store size, so clicks, paddle
// movement and hovers inside the game and inventory canvases stay accurate at
// any scale. The canvases keep their native 400x360 / 460x320 resolution.
(function () {
    var DESIGN_WIDTH = 900; // #center width
    var DESIGN_HEIGHT = 540; // #center height, language bar included
    var MARGIN_X = 12; // minimum space on the left/right of the window
    var MARGIN_BOTTOM = 8; // minimum space under the player-info line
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

        // Space taken under the window by the "Logged in player" line.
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
        // Round down to 1/1000 so the scaled window never exceeds the viewport by a fraction of a pixel.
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
    // Browser zoom / moving the window to a screen with another pixel density.
    if (window.visualViewport) window.visualViewport.addEventListener("resize", schedule);
})();
