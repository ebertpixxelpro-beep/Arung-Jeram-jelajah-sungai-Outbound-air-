document.addEventListener("DOMContentLoaded", () => {
    // Back to top logic
    const fabTop = document.getElementById("fabTop");
    
    if (fabTop) {
        window.addEventListener("scroll", () => {
            if (window.scrollY > 300) {
                fabTop.classList.add("show");
            } else {
                fabTop.classList.remove("show");
            }
        });

        fabTop.addEventListener("click", (e) => {
            e.preventDefault();
            window.scrollTo({
                top: 0,
                behavior: "smooth"
            });
        });
    }

    // Auto TOC Logic
    const articleBody = document.querySelector(".article-body");
    const tocList = document.getElementById("tocList");
    const tocHeader = document.getElementById("tocHeader");
    const tocIcon = document.getElementById("tocIcon");

    if (articleBody && tocList && tocHeader) {
        let headers = articleBody.querySelectorAll("h2, h3");
        if (headers.length > 0) {
            let ul = document.createElement("ul");
            headers.forEach((header, index) => {
                let id = header.id;
                if (!id) {
                    id = "toc-header-" + index;
                    header.id = id;
                }
                
                let li = document.createElement("li");
                let a = document.createElement("a");
                a.href = "#" + id;
                a.textContent = header.textContent;
                
                if (header.tagName.toLowerCase() === "h3") {
                    li.style.marginLeft = "20px";
                }
                
                // smooth scroll
                a.addEventListener('click', function(e) {
                    e.preventDefault();
                    document.getElementById(id).scrollIntoView({
                        behavior: 'smooth'
                    });
                });

                li.appendChild(a);
                ul.appendChild(li);
            });
            tocList.appendChild(ul);
        } else {
            document.querySelector(".toc-container").style.display = 'none';
        }

        // Toggle TOC
        tocHeader.addEventListener("click", () => {
            tocList.classList.toggle("active");
            if (tocList.classList.contains("active")) {
                tocIcon.classList.remove("bi-chevron-down");
                tocIcon.classList.add("bi-chevron-up");
            } else {
                tocIcon.classList.remove("bi-chevron-up");
                tocIcon.classList.add("bi-chevron-down");
            }
        });
    }

    // FAQ Toggle handled by Bootstrap Accordion automatically
});
