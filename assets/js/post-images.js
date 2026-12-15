for (const paragraph of document.querySelectorAll(".post-content .body p")) {
    const image = paragraph.querySelector(":scope > img:only-child, :scope > a:only-child > img:only-child");

    // The selector counts elements, so check for surrounding prose separately.
    if (image && paragraph.textContent.trim() === "") {
        paragraph.classList.add("standalone-image");
    }
}
