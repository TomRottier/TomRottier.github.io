const root = document.currentScript.getAttribute("src").replace("nav.js", "");
const nav = document.createElement("nav");

nav.innerHTML = `
  <p><strong>Tom Rottier</strong></p>
  <a href="${root}index.html">about</a>
  <a href="${root}research.html">research</a>
  <a href="${root}publications.html">publications</a>
  <a href="${root}media.html">media</a>
  <a href="https://tomrottier.com/cv/cv.pdf" target="_blank">cv</a>
  <a href="https://github.com/tomrottier">github</a>
  <a href="mailto:tomrottier@outlook.com">email</a>
`;

document.currentScript.replaceWith(nav);
