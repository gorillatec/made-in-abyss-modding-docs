(() => {
  const current = document.currentScript;
  if (!current) return;

  const root = new URL('.', current.src);
  const home = new URL('index.html', root);
  const style = document.createElement('link');
  style.rel = 'stylesheet';
  style.href = new URL('site-nav.css', root).href;
  document.head.append(style);

  const homeLink = () => {
    const homeLink = document.createElement('a');
    homeLink.href = home.href;
    homeLink.textContent = 'Home';
    homeLink.setAttribute('aria-label', 'Go to documentation home');
    return homeLink;
  };

  const backButton = () => {
    const back = document.createElement('button');
    back.type = 'button';
    back.textContent = '← Back';
    back.setAttribute('aria-label', 'Go back to the previous page');
    back.addEventListener('click', () => {
      let previous;
      try { previous = new URL(document.referrer); } catch { previous = null; }
      if (previous && previous.origin === location.origin && previous.pathname.startsWith(root.pathname)) {
        history.back();
      } else {
        location.assign(home.href);
      }
    });
    return back;
  };

  const makeControls = () => {
    const controls = document.createElement('nav');
    controls.className = 'mia-site-nav-controls';
    controls.setAttribute('aria-label', 'Page navigation');
    controls.append(homeLink(), backButton());
    return controls;
  };

  const existingNav = document.querySelector('.topbar nav');
  if (existingNav) {
    const back = backButton();
    back.className = 'mia-home-back';
    existingNav.prepend(homeLink());
    existingNav.append(back);
    return;
  }

  const materialHeader = document.querySelector('.md-header__inner');
  if (materialHeader) {
    materialHeader.append(makeControls());
    return;
  }

  const menu = makeControls();
  menu.classList.add('mia-site-nav');
  document.body.prepend(menu);
})();
