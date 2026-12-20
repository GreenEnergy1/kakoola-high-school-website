/* Ashlit Builder site script: menu, sticky header, animations, sliders, lightbox,
   counters and the contact form. No dependencies; safe to load on every page. */
(function () {
  'use strict';
  window.SW_READY = true;
  var doc = document, root = doc.documentElement;
  var reduce = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  var $$ = function (sel, el) { return Array.prototype.slice.call((el || doc).querySelectorAll(sel)); };

  // ── header ──
  var header = doc.querySelector('.sw-header');
  if (header) {
    var burger = header.querySelector('.sw-burger');
    var nav = header.querySelector('.sw-nav');
    var backdrop = doc.createElement('button');
    var previousFocus = null;
    backdrop.type = 'button';
    backdrop.className = 'sw-nav-backdrop';
    backdrop.setAttribute('aria-label', 'Close navigation menu');
    backdrop.setAttribute('tabindex', '-1');
    header.appendChild(backdrop);
    var closeButton = nav && nav.querySelector('.sw-nav-close');
    if (nav && !closeButton) {
      closeButton = doc.createElement('button');
      closeButton.type = 'button';
      closeButton.className = 'sw-nav-close';
      closeButton.setAttribute('aria-label', 'Close navigation menu');
      closeButton.innerHTML = '<span aria-hidden="true">&times;</span>';
      nav.insertBefore(closeButton, nav.firstChild);
    }

    var setOpen = function (open) {
      header.classList.toggle('sw-nav-open', open);
      if (burger) {
        burger.setAttribute('aria-expanded', open ? 'true' : 'false');
        burger.setAttribute('aria-label', open ? 'Close menu' : 'Open menu');
      }
      if (open) {
        previousFocus = doc.activeElement;
        doc.body.style.overflow = 'hidden';
        var firstControl = closeButton || (nav && nav.querySelector('a'));
        if (firstControl) window.requestAnimationFrame(function () { firstControl.focus(); });
      } else {
        doc.body.style.overflow = '';
        if (previousFocus && typeof previousFocus.focus === 'function') previousFocus.focus();
      }
    };
    if (burger) burger.addEventListener('click', function () { setOpen(!header.classList.contains('sw-nav-open')); });
    if (closeButton) closeButton.addEventListener('click', function () { setOpen(false); });
    backdrop.addEventListener('click', function () { setOpen(false); });
    $$('.sw-nav a', header).forEach(function (a) { a.addEventListener('click', function () { setOpen(false); }); });
    doc.addEventListener('keydown', function (e) {
      if (!header.classList.contains('sw-nav-open')) return;
      if (e.key === 'Escape') { setOpen(false); return; }
      if (e.key === 'Tab' && nav) {
        var focusable = $('.sw-nav-close, .sw-nav a, .sw-nav button, .sw-burger', header).filter(function (el) {
          return !el.hasAttribute('disabled') && el.offsetParent !== null;
        });
        if (!focusable.length) return;
        var first = focusable[0], last = focusable[focusable.length - 1];
        if (e.shiftKey && doc.activeElement === first) { e.preventDefault(); last.focus(); }
        else if (!e.shiftKey && doc.activeElement === last) { e.preventDefault(); first.focus(); }
      }
    });
    var onScroll = function () { header.classList.toggle('sw-scrolled', window.scrollY > 8); };
    window.addEventListener('scroll', onScroll, { passive: true });
    onScroll();
  }

  // ── entrance animations ──
  var animated = $$('[data-anim]');
  if (animated.length) {
    if (reduce || !('IntersectionObserver' in window)) {
      animated.forEach(function (el) { el.classList.add('sw-in'); });
    } else {
      var io = new IntersectionObserver(function (entries) {
        entries.forEach(function (en) {
          if (en.isIntersecting) { en.target.classList.add('sw-in'); io.unobserve(en.target); }
        });
      }, { rootMargin: '0px 0px -8% 0px', threshold: 0.08 });
      animated.forEach(function (el) { io.observe(el); });
    }
  }

  // ── counters ──
  var counters = $$('[data-count]');
  var runCounter = function (el) {
    var target = parseFloat(el.getAttribute('data-count'));
    if (!isFinite(target)) return;
    var decimals = (String(el.getAttribute('data-count')).split('.')[1] || '').length;
    var start = null, dur = 1600;
    var step = function (ts) {
      if (!start) start = ts;
      var p = Math.min(1, (ts - start) / dur);
      var v = target * (1 - Math.pow(1 - p, 3));
      el.textContent = v.toLocaleString('en-US', { minimumFractionDigits: decimals, maximumFractionDigits: decimals });
      if (p < 1) requestAnimationFrame(step);
    };
    requestAnimationFrame(step);
  };
  if (counters.length && !reduce && 'IntersectionObserver' in window) {
    var cio = new IntersectionObserver(function (entries) {
      entries.forEach(function (en) { if (en.isIntersecting) { runCounter(en.target); cio.unobserve(en.target); } });
    }, { threshold: 0.4 });
    counters.forEach(function (el) { cio.observe(el); });
  }

  // ── sliders ──
  $$('.sw-slider').forEach(function (slider) {
    // Blog and gallery sliders are populated asynchronously by their page scripts.
    if (slider.closest('#blog-post, #school-gallery')) return;
    var track = slider.querySelector('.sw-slides');
    var slides = $$('.sw-slide', slider);
    var dots = $$('.sw-sl-dots button', slider);
    if (!track || slides.length < 2) return;
    var i = 0, timer = null;
    var interval = parseFloat(slider.getAttribute('data-autoplay')) || 0;
    var go = function (n) {
      i = (n + slides.length) % slides.length;
      track.style.transform = 'translateX(' + (-100 * i) + '%)';
      dots.forEach(function (d, k) { d.classList.toggle('is-active', k === i); });
    };
    var play = function () {
      if (!interval || reduce) return;
      clearInterval(timer);
      timer = setInterval(function () { go(i + 1); }, interval * 1000);
    };
    var prev = slider.querySelector('.sw-sl-prev'), next = slider.querySelector('.sw-sl-next');
    if (prev) prev.addEventListener('click', function () { go(i - 1); play(); });
    if (next) next.addEventListener('click', function () { go(i + 1); play(); });
    dots.forEach(function (d, k) { d.addEventListener('click', function () { go(k); play(); }); });
    slider.addEventListener('mouseenter', function () { clearInterval(timer); });
    slider.addEventListener('mouseleave', play);
    var x0 = null;
    slider.addEventListener('touchstart', function (e) { x0 = e.touches[0].clientX; }, { passive: true });
    slider.addEventListener('touchend', function (e) {
      if (x0 === null) return;
      var dx = e.changedTouches[0].clientX - x0;
      if (Math.abs(dx) > 40) { go(dx < 0 ? i + 1 : i - 1); play(); }
      x0 = null;
    });
    play();
  });

  // ── lightbox ──
  var groups = $$('.sw-gallery');
  groups.forEach(function (g) {
    // Delegate so gallery.js can replace the template images after this script runs.
    g.addEventListener('click', function (e) {
      var link = e.target.closest('a[data-lightbox]');
      if (!link || !g.contains(link)) return;
      e.preventDefault();
      var items = $$('a[data-lightbox]', g);
      openLightbox(items, items.indexOf(link));
    });
  });
  function openLightbox(items, idx) {
    var box = doc.createElement('div');
    box.className = 'sw-lb';
    box.setAttribute('role', 'dialog');
    box.setAttribute('aria-modal', 'true');
    box.innerHTML = '<img alt=""><div class="sw-lb-cap"></div><button class="sw-lb-close" aria-label="Close">&times;</button>' +
      (items.length > 1 ? '<button class="sw-lb-prev" aria-label="Previous">&#8249;</button><button class="sw-lb-next" aria-label="Next">&#8250;</button>' : '');
    var im = box.querySelector('img'), cap = box.querySelector('.sw-lb-cap');
    var show = function (n) {
      idx = (n + items.length) % items.length;
      im.src = items[idx].getAttribute('href');
      var inner = items[idx].querySelector('img');
      im.alt = inner ? inner.alt : '';
      cap.textContent = items[idx].getAttribute('data-caption') || '';
    };
    var close = function () {
      box.classList.remove('is-open');
      doc.removeEventListener('keydown', key);
      setTimeout(function () { box.remove(); }, 250);
    };
    var key = function (e) {
      if (e.key === 'Escape') close();
      if (e.key === 'ArrowRight') show(idx + 1);
      if (e.key === 'ArrowLeft') show(idx - 1);
    };
    box.addEventListener('click', function (e) {
      if (e.target === box || e.target.classList.contains('sw-lb-close')) close();
      else if (e.target.classList.contains('sw-lb-prev')) show(idx - 1);
      else if (e.target.classList.contains('sw-lb-next')) show(idx + 1);
    });
    doc.addEventListener('keydown', key);
    show(idx);
    doc.body.appendChild(box);
    requestAnimationFrame(function () { box.classList.add('is-open'); });
    box.querySelector('.sw-lb-close').focus();
  }

  // ── contact forms ──
  $$('form.sw-form').forEach(function (form) {
    var status = form.querySelector('.sw-form-status');
    var say = function (msg, ok) {
      if (!status) return;
      status.textContent = msg;
      status.className = 'sw-form-status ' + (ok ? 'is-ok' : 'is-err');
    };
    form.addEventListener('submit', function (e) {
      e.preventDefault();
      if (location.protocol === 'file:') {
        say('The form sends messages once the site is uploaded to a web host with PHP.', false);
        return;
      }
      form.classList.add('is-busy');
      fetch(form.getAttribute('action') || 'contact.php', { method: 'POST', body: new FormData(form), headers: { Accept: 'application/json' } })
        .then(function (r) {
          return r.text().then(function (t) {
            var data = null;
            try { data = JSON.parse(t); } catch (err) { /* not JSON: PHP missing */ }
            if (!data) throw new Error('This host does not run PHP, so the form cannot send email here.');
            if (!r.ok || !data.ok) throw new Error(data.error || 'Sorry, your message could not be sent. Please try again.');
            return data;
          });
        })
        .then(function () {
          say(form.getAttribute('data-success') || 'Thank you! Your message has been sent.', true);
          form.reset();
        })
        .catch(function (err) { say(err.message || 'Network error. Please try again.', false); })
        .then(function () { form.classList.remove('is-busy'); });
    });
  });


  // ── database-backed homepage content ──
  function safeMediaUrl(value) {
    if (!value || typeof value !== 'string') return '';
    var url = value.trim();
    if (/^(https?:\/\/|\/|\.\/|\.\.\/)/i.test(url) && !/^\/\//.test(url)) return url;
    return '';
  }
  function apiCard(item, kind) {
    var col = doc.createElement('div');
    col.className = 'sw-col';
    col.style.setProperty('--span', kind === 'blog' ? '6' : '4');
    col.style.setProperty('--span-t', kind === 'blog' ? '6' : '6');
    col.style.setProperty('--span-m', '12');
    var article = doc.createElement('article');
    article.className = 'sw-card sw-card-shadow';
    var imageUrl = safeMediaUrl(kind === 'event' ? item.card_image_url : item.main_image_url);
    if (imageUrl) {
      var media = doc.createElement('div');
      media.className = 'sw-card-media';
      var image = doc.createElement('img');
      image.src = imageUrl;
      image.alt = kind === 'event' ? (item.event_title || 'School event') : (item.blog_title || 'School news');
      image.loading = 'lazy';
      image.decoding = 'async';
      media.appendChild(image);
      article.appendChild(media);
    }
    var body = doc.createElement('div');
    body.className = 'sw-card-body';
    var tagText = kind === 'event' ? item.event_tag : item.blog_tag;
    if (tagText) {
      var tag = doc.createElement('span');
      tag.className = 'sw-tag';
      tag.textContent = tagText;
      body.appendChild(tag);
    }
    var heading = doc.createElement('h3');
    heading.className = 'sw-card-title';
    var title = doc.createElement(kind === 'blog' ? 'a' : 'span');
    title.textContent = kind === 'event' ? (item.event_title || 'School event') : (item.blog_title || 'School news');
    if (kind === 'blog' && item.slug) {
      title.href = 'blog-post.html?slug=' + encodeURIComponent(item.slug);
      title.className = 'sw-card-title-link';
    }
    heading.appendChild(title);
    body.appendChild(heading);
    var description = doc.createElement('p');
    description.textContent = kind === 'event' ? (item.event_description || '') : (item.blog_description || '');
    body.appendChild(description);
    var dateValue = kind === 'event' ? item.event_date : item.posted_on;
    if (dateValue) {
      var date = doc.createElement('p');
      date.className = 'sw-card-date';
      date.textContent = String(dateValue);
      body.appendChild(date);
    }
    if (kind === 'blog' && item.slug) {
      var link = doc.createElement('a');
      link.className = 'sw-more';
      link.href = 'blog-post.html?slug=' + encodeURIComponent(item.slug);
      link.textContent = 'Read article';
      body.appendChild(link);
    }
    article.appendChild(body);
    col.appendChild(article);
    return col;
  }
  function populateEventRow(row, item) {
    var heading = row.querySelector('.sw-e-heading h2');
    if (heading) heading.textContent = item.event_title || 'School event';
    var description = row.querySelector('.sw-e-text .sw-rich p');
    if (description) description.textContent = item.event_description || '';
    var image = row.querySelector('.sw-e-image img');
    var imageUrl = safeMediaUrl(item.card_image_url);
    if (image && imageUrl) {
      image.src = imageUrl;
      image.alt = item.event_title || 'School event';
      image.loading = 'lazy';
      image.decoding = 'async';
    } else if (image) {
      var imageColumn = image.closest('.sw-col');
      if (imageColumn) imageColumn.remove();
      var textColumn = row.querySelector('.sw-col');
      if (textColumn) textColumn.style.setProperty('--span', '12');
    }
  }

  function loadHomepageEvents() {
    var section = doc.querySelector('#events');
    if (!section) return;
    var container = section.querySelector('.sw-container');
    if (!container) return;
    var rows = $$('.sw-row', container);
    var headingRow = rows[0];
    var eventRows = rows.slice(1);
    var status = doc.createElement('p');
    status.className = 'sw-api-status';
    status.textContent = 'Loading school events…';
    container.appendChild(status);
    fetch('/api/v1/events', { headers: { Accept: 'application/json' } })
      .then(function (response) {
        if (!response.ok) throw new Error('Request failed');
        return response.json();
      })
      .then(function (payload) {
        if (!payload || !payload.ok || !Array.isArray(payload.data)) throw new Error('Invalid API response');
        status.remove();
        var events = payload.data.slice(0, 3);
        eventRows.forEach(function (row, index) {
          if (events[index]) populateEventRow(row, events[index]);
          else row.remove();
        });
        if (!events.length) {
          var empty = doc.createElement('p');
          empty.className = 'sw-api-status';
          empty.textContent = 'There are no events to display right now.';
          if (headingRow) headingRow.after(empty);
          else container.appendChild(empty);
        }
      })
      .catch(function () {
        status.textContent = 'School events are temporarily unavailable. Please try again later.';
        status.classList.add('is-error');
      });
  }

  function loadHomepageBlog() {
    var section = doc.querySelector('#blog');
    if (!section) return;
    var container = section.querySelector('.sw-container');
    if (!container) return;
    var rows = $$('.sw-row', container);
    rows.slice(1).forEach(function (row) { row.remove(); });
    var row = doc.createElement('div');
    row.className = 'sw-row sw-gap-md sw-va-stretch homepage-latest-posts';
    var status = doc.createElement('p');
    status.className = 'sw-api-status';
    status.textContent = 'Loading school stories…';
    container.appendChild(status);
    fetch('/api/v1/blog', { headers: { Accept: 'application/json' } })
      .then(function (response) {
        if (!response.ok) throw new Error('Request failed');
        return response.json();
      })
      .then(function (payload) {
        if (!payload || !payload.ok || !Array.isArray(payload.data)) throw new Error('Invalid API response');
        status.remove();
        payload.data.slice(0, 2).forEach(function (item) {
          row.appendChild(apiCard(item, 'blog'));
        });
        if (!payload.data.length) {
          var empty = doc.createElement('p');
          empty.className = 'sw-api-status';
          empty.textContent = 'New stories will appear here soon.';
          row.appendChild(empty);
        }
        container.appendChild(row);
      })
      .catch(function () {
        status.textContent = 'School stories are temporarily unavailable. Please try again later.';
        status.classList.add('is-error');
      });
  }

  loadHomepageEvents();
  loadHomepageBlog();

  // Footer year stays current even if the site is never re-exported.
  $$('.sw-copy').forEach(function (el) {
    el.innerHTML = el.innerHTML.replace(/(©|&copy;)\s?\d{4}/, '$1 ' + new Date().getFullYear());
  });
  root.classList.add('sw-ready');
})();
