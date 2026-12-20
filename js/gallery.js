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
    // Keep the first masonry block capped at 12 images. Every remaining
    // image flows into the second block in API order, with no duplication.
    var firstGalleryLimit = 12;
    galleries.forEach(function (gallery, galleryIndex) {
      var start = galleryIndex === 0 ? 0 : firstGalleryLimit;
      var end = galleryIndex === 0
        ? Math.min(firstGalleryLimit, items.length)
        : items.length;
      for (var i = start; i < end; i++) {
        var node = makeGalleryItem(items[i], i);
        if (node) gallery.appendChild(node);
      }
      if (!gallery.children.length && galleryIndex === 0) {
        showMessage(gallery, 'Gallery photos will appear here soon.');
      }
    });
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
      var shuffled = items.slice();
      for (var i = shuffled.length - 1; i > 0; i--) {
        var j = Math.floor(Math.random() * (i + 1));
        var swap = shuffled[i];
        shuffled[i] = shuffled[j];
        shuffled[j] = swap;
      }
      renderGalleries(shuffled);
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
