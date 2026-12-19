/* Database-backed Ashlit blog pages. Keeps the exported Ashlit layout intact. */
(function () {
  'use strict';

  var doc = document;
  var safeUrl = function (value) {
    if (typeof value !== 'string') return '';
    var url = value.trim();
    return /^(https?:\/\/|\/|\.\/|\.\.\/)/i.test(url) && !/^\/\//.test(url) ? url : '';
  };
  var text = function (value, fallback) {
    return value == null || value === '' ? (fallback || '') : String(value);
  };
  var dateText = function (value) {
    if (!value) return '';
    var d = new Date(value);
    return isNaN(d.getTime()) ? String(value) : d.toLocaleDateString(undefined, { year: 'numeric', month: 'long', day: 'numeric' });
  };
  var getArticles = function () {
    return fetch('/api/v1/blog', { headers: { Accept: 'application/json' } })
      .then(function (r) {
        if (!r.ok) throw new Error('Blog request failed');
        return r.json();
      })
      .then(function (payload) {
        if (!payload || !payload.ok || !Array.isArray(payload.data)) throw new Error('Invalid blog response');
        return payload.data;
      });
  };
  var articleUrl = function (item) {
    return 'blog-post.html?slug=' + encodeURIComponent(item.slug || '');
  };
  var setCard = function (card, item) {
    if (!card || !item) return;
    var image = card.querySelector('.sw-card-media img');
    var media = card.querySelector('.sw-card-media');
    var imageUrl = safeUrl(item.main_image_url);
    if (imageUrl) {
      if (!media) {
        media = doc.createElement('div');
        media.className = 'sw-card-media';
        card.insertBefore(media, card.firstChild);
        image = doc.createElement('img');
        media.appendChild(image);
      }
      image.src = imageUrl;
      image.alt = text(item.blog_title, 'Kakoola High School story');
      image.loading = 'lazy';
      image.decoding = 'async';
    } else if (media) {
      media.remove();
    }
    var body = card.querySelector('.sw-card-body');
    if (!body) return;
    var tag = body.querySelector('.sw-tag');
    if (item.blog_tag) {
      if (!tag) {
        tag = doc.createElement('span');
        tag.className = 'sw-tag';
        body.insertBefore(tag, body.firstChild);
      }
      tag.textContent = item.blog_tag;
    } else if (tag) tag.remove();

    var heading = body.querySelector('.sw-card-title');
    if (heading) {
      var link = heading.querySelector('a');
      if (!link) {
        link = doc.createElement('a');
        link.className = 'sw-card-title-link';
        heading.textContent = '';
        heading.appendChild(link);
      }
      link.href = articleUrl(item);
      link.textContent = text(item.blog_title, 'School story');
    }
    var paragraphs = body.querySelectorAll('p');
    if (paragraphs[0]) paragraphs[0].textContent = text(item.blog_description);
    var more = body.querySelector('.sw-more');
    if (!more) {
      more = doc.createElement('a');
      more.className = 'sw-more';
      body.appendChild(more);
    }
    more.href = articleUrl(item);
    more.textContent = 'Read article';
  };
  var showStatus = function (parent, message, isError) {
    var status = parent.querySelector('.sw-blog-status');
    if (!status) {
      status = doc.createElement('p');
      status.className = 'sw-blog-status';
      parent.appendChild(status);
    }
    status.textContent = message;
    status.classList.toggle('is-error', !!isError);
  };
  var renderListing = function (items) {
    var section = doc.querySelector('.x-stvcxaad7h');
    if (!section) return;
    var cards = Array.prototype.slice.call(section.querySelectorAll('.sw-card'));
    if (!items.length) {
      showStatus(section.querySelector('.sw-container') || section, 'New stories will appear here soon.');
      return;
    }
    cards.forEach(function (card, index) {
      if (items[index]) setCard(card, items[index]);
      else card.closest('.sw-el') ? card.closest('.sw-el').remove() : card.remove();
    });

    var sidebar = section.querySelector('.sw-col.sw-bordered');
    if (sidebar) {
      var blocks = sidebar.querySelectorAll('.sw-e-text .sw-rich');
      var latest = items.slice(0, 5);
      Array.prototype.forEach.call(blocks, function (block, index) {
        var item = latest[index];
        if (!item) {
          block.closest('.sw-e-text').remove();
          return;
        }
        block.textContent = '';
        var link = doc.createElement('a');
        link.href = articleUrl(item);
        link.textContent = text(item.blog_title, 'Read article');
        block.appendChild(link);
        var divider = block.closest('.sw-e-text').nextElementSibling;
        if (divider && !divider.classList.contains('sw-e-divider')) {
          divider = null;
        }
      });
    }
  };
  var parseImages = function (value) {
    if (!value) return [];
    if (Array.isArray(value)) return value;
    try {
      var parsed = JSON.parse(value);
      if (Array.isArray(parsed)) return parsed;
    } catch (e) {}
    return String(value).split(/[\n,]+/).map(function (v) { return v.trim(); }).filter(Boolean);
  };
  var renderPost = function (item) {
    var section = doc.querySelector('#blog-post');
    if (!section) return;
    var main = section.querySelector('.sw-row .sw-col');
    if (!main) return;
    var heading = main.querySelector('.sw-e-heading h2');
    if (heading) heading.textContent = text(item.blog_title, 'Article');
    var figure = main.querySelector('.sw-figure');
    if (figure) {
      var image = figure.querySelector('img');
      var imageUrl = safeUrl(item.main_image_url);
      if (image && imageUrl) {
        image.src = imageUrl;
        image.alt = text(item.blog_title, 'Kakoola High School story');
      } else if (figure && !imageUrl) figure.remove();
      var caption = figure.querySelector('figcaption');
      if (caption) caption.textContent = text(item.blog_description);
    }
    var subheading = main.querySelector('.sw-e-heading h3');
    if (subheading) {
      subheading.textContent = text(item.blog_description);
      subheading.closest('.sw-e-heading').hidden = !item.blog_description;
    }
    var richBlocks = main.querySelectorAll('.sw-e-text .sw-rich');
    if (richBlocks.length) {
      var content = text(item.blog_content, item.blog_description);
      var paragraphs = content.split(/\n\s*\n/).map(function (p) { return p.trim(); }).filter(Boolean);
      richBlocks[0].textContent = '';
      paragraphs.forEach(function (paragraph) {
        var p = doc.createElement('p');
        p.textContent = paragraph;
        richBlocks[0].appendChild(p);
      });
      for (var i = 1; i < richBlocks.length; i++) richBlocks[i].closest('.sw-e-text').remove();
    }
    var slider = main.querySelector('.sw-slider');
    var images = parseImages(item.slider_images_urls).map(safeUrl).filter(Boolean);
    if (slider) {
      if (!images.length) slider.closest('.sw-e-slider').remove();
      else {
        var track = slider.querySelector('.sw-slides');
        var dots = slider.querySelector('.sw-sl-dots');
        track.textContent = '';
        if (dots) dots.textContent = '';
        images.forEach(function (url, index) {
          var slide = doc.createElement('div');
          slide.className = 'sw-slide';
          var img = doc.createElement('img');
          img.src = url;
          img.alt = text(item.blog_title, 'Article image') + ' — image ' + (index + 1);
          img.loading = 'lazy';
          img.decoding = 'async';
          slide.appendChild(img);
          track.appendChild(slide);
          if (dots) {
            var dot = doc.createElement('button');
            dot.type = 'button';
            dot.setAttribute('aria-label', 'Slide ' + (index + 1));
            if (index === 0) dot.className = 'is-active';
            dot.addEventListener('click', function () {
              track.style.transform = 'translateX(' + (-100 * index) + '%)';
              Array.prototype.forEach.call(dots.querySelectorAll('button'), function (button, buttonIndex) {
                button.classList.toggle('is-active', buttonIndex === index);
              });
            });
            dots.appendChild(dot);
          }
        });
        if (images.length < 2) {
          slider.setAttribute('data-autoplay', '0');
          if (dots) dots.hidden = true;
        }
      }
    }
    var breadcrumb = doc.querySelector('.x-postbody .sw-rich');
    if (breadcrumb) {
      breadcrumb.textContent = '';
      var home = doc.createElement('a');
      home.href = 'index.html';
      home.textContent = 'Home';
      var blog = doc.createElement('a');
      blog.href = 'blog.html';
      blog.textContent = 'Blog';
      breadcrumb.appendChild(home);
      breadcrumb.appendChild(doc.createTextNode(' / '));
      breadcrumb.appendChild(blog);
      breadcrumb.appendChild(doc.createTextNode(' / ' + text(item.blog_title, 'Article')));
    }
    doc.title = text(item.blog_title, 'Article') + ' | Kakoola High School';
    var meta = doc.querySelector('meta[name="description"]');
    if (meta) meta.setAttribute('content', text(item.blog_description, 'News and stories from Kakoola High School.'));
  };
  var loadPost = function () {
    var slug = new URLSearchParams(window.location.search).get('slug');
    var section = doc.querySelector('#blog-post');
    if (!slug) {
      if (section) showStatus(section, 'No article was selected. Return to the blog and choose a story.', true);
      return;
    }
    fetch('/api/v1/blog/' + encodeURIComponent(slug), { headers: { Accept: 'application/json' } })
      .then(function (r) {
        if (!r.ok) throw new Error(r.status === 404 ? 'This article could not be found.' : 'This article is temporarily unavailable.');
        return r.json();
      })
      .then(function (payload) {
        if (!payload || !payload.ok || !payload.data) throw new Error('Invalid article response');
        renderPost(payload.data);
      })
      .catch(function (err) { if (section) showStatus(section, err.message, true); });
  };

  if (doc.querySelector('.x-stvcxaad7h')) {
    getArticles().then(renderListing).catch(function () {
      var section = doc.querySelector('.x-stvcxaad7h');
      if (section) showStatus(section.querySelector('.sw-container') || section, 'Blog stories are temporarily unavailable. Please try again later.', true);
    });
  }
  if (doc.querySelector('#blog-post')) loadPost();
})();