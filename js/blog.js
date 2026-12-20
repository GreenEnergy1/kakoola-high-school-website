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
  var newestFirst = function (items) {
    return (items || []).slice().sort(function (a, b) {
      var dateA = Date.parse(a.posted_on || '') || 0;
      var dateB = Date.parse(b.posted_on || '') || 0;
      if (dateA !== dateB) return dateB - dateA;
      return (Number(b.blog_id) || 0) - (Number(a.blog_id) || 0);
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
  var renderSidebar = function (page, items, excludedSlug, headingText) {
    var sidebar = page.querySelector('.sw-col.sw-bordered');
    if (!sidebar) return;
    var heading = sidebar.querySelector('.sw-e-heading h3, h3');
    if (heading) heading.textContent = headingText || 'Latest posts';
    Array.prototype.slice.call(sidebar.querySelectorAll('.sw-e-text, .sw-e-divider, .latest-post-card, .latest-post-empty')).forEach(function (node) { node.remove(); });
    var latest = newestFirst(items).filter(function (item) {
      return item && item.slug && item.slug !== excludedSlug;
    }).slice(0, 7);
    var anchor = sidebar.querySelector('.sw-e-button, .sw-button, a[href="blog.html"]');
    latest.forEach(function (item, index) {
      var card = doc.createElement('a');
      card.className = 'latest-post-card';
      card.href = articleUrl(item);
      card.setAttribute('aria-label', 'Read: ' + text(item.blog_title, 'School story'));

      var number = doc.createElement('span');
      number.className = 'latest-post-card-number';
      number.setAttribute('aria-hidden', 'true');
      number.textContent = String(index + 1).padStart(2, '0');

      var content = doc.createElement('span');
      content.className = 'latest-post-card-content';
      var title = doc.createElement('span');
      title.className = 'latest-post-card-title';
      title.textContent = text(item.blog_title, 'Read article');
      content.appendChild(title);

      var meta = doc.createElement('span');
      meta.className = 'latest-post-card-meta';
      var category = doc.createElement('span');
      category.className = 'latest-post-card-category';
      category.textContent = text(item.blog_tag, 'School news');
      meta.appendChild(category);
      if (item.posted_on) {
        var date = doc.createElement('span');
        date.className = 'latest-post-card-date';
        date.textContent = dateText(item.posted_on);
        meta.appendChild(date);
      }
      content.appendChild(meta);

      card.appendChild(number);
      card.appendChild(content);
      if (anchor && anchor.parentNode === sidebar) sidebar.insertBefore(card, anchor);
      else sidebar.appendChild(card);
    });
    if (!latest.length) {
      var empty = doc.createElement('p');
      empty.className = 'latest-post-empty';
      empty.textContent = 'No other stories yet.';
      if (anchor && anchor.parentNode === sidebar) sidebar.insertBefore(empty, anchor);
      else sidebar.appendChild(empty);
    }
  };
  var renderListing = function (items) {
    var section = doc.querySelector('.x-stvcxaad7h');
    if (!section) return;
    var orderedItems = newestFirst(items);
    renderSidebar(section, orderedItems, '', 'Latest posts');
    var featuredItem = orderedItems[0];
    var extraItems = orderedItems.slice(1, 7);
    var rows = Array.prototype.slice.call(section.querySelectorAll('.sw-row'));
    var featuredRow = section.querySelector('.sw-row.x-rc95zpkplh') || rows[0];
    var headingRow = section.querySelector('.sw-row.x-r8s1wqea06');
    var existingCards = Array.prototype.slice.call(section.querySelectorAll('.sw-card'));
    if (!featuredItem) {
      showStatus(section.querySelector('.sw-container') || section, 'New stories will appear here soon.');
      return;
    }
    if (existingCards[0]) setCard(existingCards[0], featuredItem);

    var extraTemplate = existingCards[1] || existingCards[0];
    rows.forEach(function (row) {
      if (row !== featuredRow && row !== headingRow) row.remove();
    });
    var grid = section.querySelector('.blog-extra-grid');
    if (!grid) {
      grid = doc.createElement('div');
      grid.className = 'blog-extra-grid';
      if (headingRow && headingRow.parentNode) headingRow.parentNode.insertBefore(grid, headingRow.nextSibling);
      else if (featuredRow && featuredRow.parentNode) featuredRow.parentNode.insertBefore(grid, featuredRow.nextSibling);
      else (section.querySelector('.sw-container') || section).appendChild(grid);
    }
    grid.textContent = '';
    extraItems.forEach(function (item) {
      var card = extraTemplate.cloneNode(true);
      card.className = 'sw-card sw-card-shadow blog-extra-card';
      card.removeAttribute('id');
      setCard(card, item);
      grid.appendChild(card);
    });

  };
  var renderArchive = function (items) {
    var section = doc.querySelector('.x-sa8f92col2');
    if (!section) return;
    var container = section.querySelector('.sw-container');
    if (!container) return;
    var grid = container.querySelector('.blog-archive-grid');
    if (!grid) {
      grid = doc.createElement('div');
      grid.className = 'blog-archive-grid';
      container.textContent = '';
      container.appendChild(grid);
    }
    grid.textContent = '';
    var articles = newestFirst(items);
    if (!articles.length) {
      showStatus(grid, 'No articles have been published yet.');
      return;
    }
    articles.forEach(function (item) {
      if (!item || !item.slug) return;
      var card = doc.createElement('a');
      card.className = 'sw-card sw-card-shadow archive-card';
      card.href = articleUrl(item);
      var imageUrl = safeUrl(item.main_image_url);
      if (imageUrl) {
        var media = doc.createElement('div');
        media.className = 'sw-card-media';
        var image = doc.createElement('img');
        image.src = imageUrl;
        image.alt = text(item.blog_title, 'Kakoola High School story');
        image.loading = 'lazy';
        image.decoding = 'async';
        media.appendChild(image);
        card.appendChild(media);
      }
      var body = doc.createElement('div');
      body.className = 'sw-card-body';
      if (item.blog_tag) {
        var tag = doc.createElement('span');
        tag.className = 'sw-tag';
        tag.textContent = item.blog_tag;
        body.appendChild(tag);
      }
      var title = doc.createElement('h2');
      title.className = 'sw-card-title';
      title.textContent = text(item.blog_title, 'School story');
      body.appendChild(title);
      var description = doc.createElement('p');
      description.textContent = text(item.blog_description);
      body.appendChild(description);
      if (item.posted_on) {
        var date = doc.createElement('span');
        date.className = 'archive-card-date';
        date.textContent = dateText(item.posted_on);
        body.appendChild(date);
      }
      card.appendChild(body);
      grid.appendChild(card);
    });
  };
  var parseImages = function (value) {
    if (!value) return [];
    var normalize = function (entry) {
      if (typeof entry === 'string') return entry.trim();
      if (entry && typeof entry === 'object') {
        return text(entry.url || entry.src || entry.image_url || entry.image || entry.file_url, '').trim();
      }
      return '';
    };
    if (Array.isArray(value)) return value.map(normalize).filter(Boolean);
    var raw = String(value).trim();
    if (!raw || raw === '[]' || raw === 'null') return [];
    try {
      var parsed = JSON.parse(raw);
      if (Array.isArray(parsed)) return parsed.map(normalize).filter(Boolean);
      if (parsed && typeof parsed === 'object') {
        var entries = parsed.images || parsed.urls || parsed.items;
        if (Array.isArray(entries)) return entries.map(normalize).filter(Boolean);
        var single = normalize(parsed);
        if (single) return [single];
      }
    } catch (e) {}
    return raw.split(/[\n,;]+/).map(function (v) { return v.trim().replace(/^['"]|['"]$/g, ''); }).filter(Boolean);
  };
  var copyText = function (value) {
    if (navigator.clipboard && window.isSecureContext) {
      return navigator.clipboard.writeText(value);
    }
    return new Promise(function (resolve, reject) {
      var field = doc.createElement('textarea');
      field.value = value;
      field.setAttribute('readonly', '');
      field.style.position = 'fixed';
      field.style.opacity = '0';
      doc.body.appendChild(field);
      field.select();
      try {
        var copied = doc.execCommand('copy');
        field.remove();
        copied ? resolve() : reject(new Error('Copy failed'));
      } catch (error) {
        field.remove();
        reject(error);
      }
    });
  };
  var updateShareLinks = function (item) {
    var pageUrl = window.location.origin + window.location.pathname + window.location.search;
    var title = text(item.blog_title, 'Kakoola High School');
    var encodedUrl = encodeURIComponent(pageUrl);
    var encodedTitle = encodeURIComponent(title);
    var shareTargets = {
      facebook: 'https://www.facebook.com/sharer/sharer.php?u=' + encodedUrl,
      x: 'https://twitter.com/intent/tweet?url=' + encodedUrl + '&text=' + encodedTitle,
      whatsapp: 'https://api.whatsapp.com/send?text=' + encodedTitle + '%20' + encodedUrl,
      reddit: 'https://www.reddit.com/submit?url=' + encodedUrl + '&title=' + encodedTitle,
      telegram: 'https://t.me/share/url?url=' + encodedUrl + '&text=' + encodedTitle
    };
    Object.keys(shareTargets).forEach(function (network) {
      var link = doc.querySelector('[data-share-network="' + network + '"]');
      if (link) link.href = shareTargets[network];
    });
    var copyButtons = doc.querySelectorAll('[data-copy-link]');
    copyButtons.forEach(function (copyButton) {
      if (copyButton.dataset.bound) return;
      copyButton.dataset.bound = 'true';
      copyButton.addEventListener('click', function () {
        copyText(pageUrl).then(function () {
          copyButton.setAttribute('aria-label', 'Link copied');
          copyButton.title = 'Link copied';
        }).catch(function () { window.prompt('Copy this article link:', pageUrl); });
      });
    });
    var canonical = doc.querySelector('link[rel="canonical"]');
    if (canonical) canonical.href = pageUrl;
    var ogUrl = doc.querySelector('meta[property="og:url"]');
    if (ogUrl) ogUrl.content = pageUrl;
    var ogTitle = doc.querySelector('meta[property="og:title"]');
    if (ogTitle) ogTitle.content = title + ' | Kakoola High School';
    var ogDescription = doc.querySelector('meta[property="og:description"]');
    if (ogDescription) ogDescription.content = text(item.blog_description, 'News and stories from Kakoola High School.');
  };
  var authorInitials = function (value) {
    return text(value, 'Kakoola High School').trim().split(/\s+/).slice(0, 2).map(function (part) {
      return part.charAt(0).toUpperCase();
    }).join('') || 'KH';
  };
  var renderPost = function (item) {
    var section = doc.querySelector('#blog-post');
    if (!section) return;
    var main = section.querySelector('.sw-row .sw-col');
    if (!main) return;
    var heading = main.querySelector('.sw-e-heading h2');
    if (heading) heading.textContent = text(item.blog_title, 'Article');
    var oldByline = main.querySelector('.blog-author-byline');
    if (oldByline) oldByline.remove();
    var byline = doc.createElement('div');
    byline.className = 'blog-author-byline kh-author';
    var authorPhoto = safeUrl(item.author_photo_url);
    var avatar = doc.createElement('div');
    avatar.className = 'kh-avatar';
    if (authorPhoto) {
      var avatarImage = doc.createElement('img');
      avatarImage.src = authorPhoto;
      avatarImage.alt = '';
      avatarImage.loading = 'lazy';
      avatarImage.decoding = 'async';
      avatarImage.onerror = function () {
        avatarImage.remove();
        avatar.textContent = authorInitials(item.author_name || item.author_username);
        avatar.classList.add('is-placeholder');
      };
      avatar.appendChild(avatarImage);
    } else {
      avatar.textContent = authorInitials(item.author_name || item.author_username);
      avatar.classList.add('is-placeholder');
    }
    var authorCopy = doc.createElement('div');
    var authorName = doc.createElement('strong');
    authorName.textContent = text(item.author_name, text(item.author_username, 'Kakoola High School'));
    var authorDescription = doc.createElement('p');
    authorDescription.textContent = text(item.author_role, 'School Administration');
    authorCopy.appendChild(authorName);
    authorCopy.appendChild(authorDescription);
    byline.appendChild(avatar);
    byline.appendChild(authorCopy);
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
    // The post's featured image is a useful first slide when no gallery URLs have been added yet.
    var featuredImage = safeUrl(item.main_image_url);
    if (!images.length && featuredImage) images = [featuredImage];
    else if (featuredImage && images.indexOf(featuredImage) === -1) images.unshift(featuredImage);
    if (slider) {
      var sliderSection = slider.closest('.sw-e-slider');
      if (!images.length) {
        if (sliderSection) sliderSection.remove();
      } else {
        var track = slider.querySelector('.sw-slides');
        var dots = slider.querySelector('.sw-sl-dots');
        if (track) track.textContent = '';
        if (dots) dots.textContent = '';
        if (track) track.style.transform = 'translateX(0%)';
        var indexNow = 0;
        var timer = null;
        var reduceMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
        images.forEach(function (url, index) {
          var slide = doc.createElement('div');
          slide.className = 'sw-slide';
          var img = doc.createElement('img');
          img.src = url;
          img.alt = text(item.blog_title, 'Article image') + ' — image ' + (index + 1);
          img.loading = index === 0 ? 'eager' : 'lazy';
          img.decoding = 'async';
          slide.appendChild(img);
          if (track) track.appendChild(slide);
          if (dots && images.length > 1) {
            var dot = doc.createElement('button');
            dot.type = 'button';
            dot.setAttribute('aria-label', 'Show image ' + (index + 1));
            dot.setAttribute('aria-current', index === 0 ? 'true' : 'false');
            if (index === 0) dot.className = 'is-active';
            dots.appendChild(dot);
          }
        });
        var dotButtons = dots ? Array.prototype.slice.call(dots.querySelectorAll('button')) : [];
        var go = function (next) {
          indexNow = (next + images.length) % images.length;
          if (track) track.style.transform = 'translateX(' + (-100 * indexNow) + '%)';
          dotButtons.forEach(function (button, i) {
            button.classList.toggle('is-active', i === indexNow);
            button.setAttribute('aria-current', i === indexNow ? 'true' : 'false');
          });
        };
        var stop = function () { if (timer) window.clearInterval(timer); timer = null; };
        var play = function () {
          stop();
          if (images.length > 1 && !reduceMotion) {
            timer = window.setInterval(function () { go(indexNow + 1); }, 5000);
          }
        };
        dotButtons.forEach(function (button, i) {
          button.addEventListener('click', function () { go(i); play(); });
        });
        if (dots) dots.hidden = images.length < 2;
        slider.setAttribute('data-autoplay', images.length > 1 ? '5' : '0');
        slider.addEventListener('mouseenter', stop);
        slider.addEventListener('mouseleave', play);
        var touchStartX = null;
        slider.addEventListener('touchstart', function (event) {
          if (event.touches.length) touchStartX = event.touches[0].clientX;
        }, { passive: true });
        slider.addEventListener('touchend', function (event) {
          if (touchStartX === null || !event.changedTouches.length) return;
          var delta = event.changedTouches[0].clientX - touchStartX;
          if (Math.abs(delta) > 40 && images.length > 1) {
            go(indexNow + (delta < 0 ? 1 : -1));
            play();
          }
          touchStartX = null;
        }, { passive: true });
        play();
      }
    }
    // Match the author card treatment from the original master-branch mockup.
    var articleSlider = main.querySelector('.sw-e-slider');
    if (articleSlider && articleSlider.parentNode) articleSlider.parentNode.insertBefore(byline, articleSlider.nextSibling);
    else {
      var contentBlock = main.querySelector('.sw-e-text');
      if (contentBlock && contentBlock.parentNode) contentBlock.parentNode.insertBefore(byline, contentBlock.nextSibling);
      else main.appendChild(byline);
    }
    // These Ashlit demo blocks have no corresponding fields in the blog API.
    Array.prototype.slice.call(main.querySelectorAll('.sw-e-feature, .sw-e-testimonial')).forEach(function (node) { node.remove(); });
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
    updateShareLinks(item);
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
        getArticles().then(function (articles) {
          renderSidebar(section, articles, payload.data.slug || slug, 'More stories');
        }).catch(function () {
          renderSidebar(section, [], payload.data.slug || slug);
        });
      })
      .catch(function (err) { if (section) showStatus(section, err.message, true); });
  };

  if (doc.querySelector('.x-stvcxaad7h') || doc.querySelector('.x-sa8f92col2')) {
    getArticles().then(function (articles) {
      if (doc.querySelector('.x-stvcxaad7h')) renderListing(articles);
      if (doc.querySelector('.x-sa8f92col2')) renderArchive(articles);
    }).catch(function () {
      var section = doc.querySelector('.x-stvcxaad7h, .x-sa8f92col2');
      if (section) showStatus(section.querySelector('.sw-container') || section, 'Blog stories are temporarily unavailable. Please try again later.', true);
    });
  }
  if (doc.querySelector('#blog-post')) loadPost();
})();