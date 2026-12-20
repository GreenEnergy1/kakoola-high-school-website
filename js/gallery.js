/* Database-backed school gallery. Preserves the Ashlit gallery and slider markup. */
(function () {
  'use strict';

  var doc = document;
  var section = doc.querySelector('#school-gallery');
  if (!section) return;

  function safeUrl(value) {
    if (typeof value !== 'string') return '';
    var url = value.trim();
    var allowed = url.indexOf('https://') === 0 || url.indexOf('http://') === 0 ||
      (url.charAt(0) === '/' && url.charAt(1) !== '/') ||
      url.indexOf('./') === 0 || url.indexOf('../') === 0;
    return allowed ? url : '';
  }
  function captionOf(item) {
    return item.img_caption == null ? '' : String(item.img_caption).trim();
  }
  function isSliderImage(item) {
    return item.in_slider === true || item.in_slider === 1 || item.in_slider === '1';
  }
  function showMessage(parent, message, isError) {
    var status = parent.querySelector('.sw-gallery-status');
    if (!status) {
      status = doc.createElement('p');
      status.className = 'sw-gallery-status';
      parent.appendChild(status);
    }
    status.textContent = message;
    if (isError) status.classList.add('is-error');
  }
  function makeGalleryItem(item, index) {
    var url = safeUrl(item.img_url);
    if (!url) return null;
    var caption = captionOf(item);
    var link = doc.createElement('a');
    link.className = 'sw-gal-item';
    link.href = url;
    link.setAttribute('data-lightbox', '');
    link.setAttribute('data-caption', caption);
    var image = doc.createElement('img');
    image.src = url;
    image.alt = caption || ('Kakoola High School gallery image ' + (index + 1));
    image.loading = 'lazy';
    image.decoding = 'async';
    link.appendChild(image);
    return link;
  }
  function renderSlider(items) {
    var element = section.querySelector('.sw-e-slider');
    if (!element) return;
    var slider = element.querySelector('.sw-slider');
    var track = slider && slider.querySelector('.sw-slides');
    var dots = slider && slider.querySelector('.sw-sl-dots');
    if (!slider || !track) return;
    if (!items.length) {
      element.remove();
      return;
    }
    track.textContent = '';
    if (dots) dots.textContent = '';
    items.forEach(function (item, index) {
      var url = safeUrl(item.img_url);
      if (!url) return;
      var slide = doc.createElement('div');
      slide.className = 'sw-slide';
      var image = doc.createElement('img');
      image.src = url;
      image.alt = captionOf(item) || ('Kakoola High School featured image ' + (index + 1));
      image.loading = index === 0 ? 'eager' : 'lazy';
      image.decoding = 'async';
      slide.appendChild(image);
      track.appendChild(slide);
      if (dots && items.length > 1) {
        var dot = doc.createElement('button');
        dot.type = 'button';
        dot.setAttribute('aria-label', 'Show featured image ' + (index + 1));
        dot.setAttribute('aria-current', index === 0 ? 'true' : 'false');
        if (index === 0) dot.className = 'is-active';
        dots.appendChild(dot);
      }
    });
    var slides = Array.prototype.slice.call(track.querySelectorAll('.sw-slide'));
    if (!slides.length) {
      element.remove();
      return;
    }
    var buttons = dots ? Array.prototype.slice.call(dots.querySelectorAll('button')) : [];
    var current = 0, timer = null;
    var reduce = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    function go(next) {
      current = (next + slides.length) % slides.length;
      track.style.transform = 'translateX(' + (-100 * current) + '%)';
      buttons.forEach(function (button, i) {
        button.classList.toggle('is-active', i === current);
        button.setAttribute('aria-current', i === current ? 'true' : 'false');
      });
    }
    function stop() {
      if (timer) window.clearInterval(timer);
      timer = null;
    }
    function play() {
      stop();
      if (slides.length > 1 && !reduce) timer = window.setInterval(function () { go(current + 1); }, 5000);
    }
    buttons.forEach(function (button, i) {
      button.addEventListener('click', function () { go(i); play(); });
    });
    if (dots) dots.hidden = slides.length < 2;
    slider.setAttribute('data-autoplay', slides.length > 1 ? '5' : '0');
    slider.addEventListener('mouseenter', stop);
    slider.addEventListener('mouseleave', play);
    var startX = null;
    slider.addEventListener('touchstart', function (event) {
      if (event.touches.length) startX = event.touches[0].clientX;
    }, { passive: true });
    slider.addEventListener('touchend', function (event) {
      if (startX === null || !event.changedTouches.length) return;
      var delta = event.changedTouches[0].clientX - startX;
      if (Math.abs(delta) > 40 && slides.length > 1) {
        go(current + (delta < 0 ? 1 : -1));
        play();
      }
      startX = null;
    }, { passive: true });
    play();
  }
  function renderGalleries(items) {
    var galleries = Array.prototype.slice.call(section.querySelectorAll('.sw-gallery'));
    if (!galleries.length) return;
    galleries.forEach(function (gallery) { gallery.textContent = ''; });
    if (!items.length) {
      showMessage(galleries[0], 'Gallery photos will appear here soon.');
      return;
    }

    // The first gallery remains a 12-image feature block. The second gallery
    // displays 13 rows x 3 columns (39 images) per page on desktop.
    var featuredLimit = 12;
    var pageSize = 39;
    var featuredGallery = galleries[0];
    var pagedGallery = galleries[1];

    for (var i = 0; i < Math.min(featuredLimit, items.length); i++) {
      var featuredNode = makeGalleryItem(items[i], i);
      if (featuredNode) featuredGallery.appendChild(featuredNode);
    }
    if (!pagedGallery) return;

    var pageItems = items.slice(featuredLimit);
    var totalPages = Math.max(1, Math.ceil(pageItems.length / pageSize));
    var currentPage = 1;
    var pagination = doc.createElement('nav');
    pagination.className = 'gallery-pagination';
    pagination.setAttribute('aria-label', 'Gallery pages');
    pagination.setAttribute('aria-live', 'polite');

    function makePageButton(label, page, className, ariaLabel) {
      var button = doc.createElement('button');
      button.type = 'button';
      button.className = className || '';
      button.textContent = label;
      button.setAttribute('aria-label', ariaLabel || ('Go to page ' + page));
      button.addEventListener('click', function () {
        if (page === currentPage || page < 1 || page > totalPages) return;
        currentPage = page;
        renderPage();
      });
      return button;
    }

    function renderPage() {
      pagedGallery.textContent = '';
      var from = (currentPage - 1) * pageSize;
      var to = Math.min(from + pageSize, pageItems.length);
      for (var i = from; i < to; i++) {
        var node = makeGalleryItem(pageItems[i], featuredLimit + i);
        if (node) pagedGallery.appendChild(node);
      }

      pagination.textContent = '';
      var previous = makePageButton('Previous', currentPage - 1, 'gallery-page-control',
        'Go to previous gallery page');
      previous.disabled = currentPage === 1;
      pagination.appendChild(previous);

      for (var page = 1; page <= totalPages; page++) {
        var pageButton = makePageButton(String(page), page, 'gallery-page-number');
        if (page === currentPage) {
          pageButton.classList.add('is-current');
          pageButton.setAttribute('aria-current', 'page');
        }
        pagination.appendChild(pageButton);
      }

      var next = makePageButton('Next', currentPage + 1, 'gallery-page-control',
        'Go to next gallery page');
      next.disabled = currentPage === totalPages;
      pagination.appendChild(next);

      var status = doc.createElement('span');
      status.className = 'gallery-page-status';
      status.textContent = 'Page ' + currentPage + ' of ' + totalPages;
      pagination.appendChild(status);
    }

    var galleryRow = pagedGallery.closest('.sw-row');
    if (galleryRow && galleryRow.parentNode) {
      galleryRow.parentNode.insertBefore(pagination, galleryRow.nextSibling);
    } else {
      pagedGallery.parentNode.appendChild(pagination);
    }
    renderPage();
  }

  fetch('/api/v1/gallery', { headers: { Accept: 'application/json' } })
    .then(function (response) {
      if (!response.ok) throw new Error('Gallery request failed');
      return response.json();
    })
    .then(function (payload) {
      if (!payload || !payload.ok || !Array.isArray(payload.data)) throw new Error('Invalid gallery response');
      var items = payload.data.filter(function (item) { return item && safeUrl(item.img_url); });
      // API order is newest first. The slider always features the seven newest
      // records; gallery blocks are shuffled independently on every page load.
      renderSlider(items.slice(0, 7));
      // Preserve API order so pagination remains stable between visits.
      renderGalleries(items);
    })
    .catch(function () {
      showMessage(section.querySelector('.sw-container') || section,
        'The gallery is temporarily unavailable. Please try again later.', true);
      var slider = section.querySelector('.sw-e-slider');
      if (slider) slider.remove();
      Array.prototype.forEach.call(section.querySelectorAll('.sw-gallery'), function (gallery) {
        gallery.textContent = '';
      });
    });
})();
