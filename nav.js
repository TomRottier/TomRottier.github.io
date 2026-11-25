const nav = document.createElement("nav");

nav.innerHTML = `
  <p><strong>Tom Rottier</strong></p>
  <a href="index.html">about</a>
  <a href="research.html">research</a>
  <a href="cv.pdf">cv</a>
  <a href="https://github.com/tomrottier">github</a>
  <a href="mailto:tomrottier@outlook.com">email</a>
`;

document.currentScript.replaceWith(nav);
