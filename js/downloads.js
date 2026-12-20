/* Database-backed Download Center. Keeps the Ashlit card presentation. */
(function () {
  'use strict';
  var section = document.querySelector('.sw-section.x-sls8sxuu88');
  if (!section) return;
  var row = section.querySelector('.sw-row');
  if (!row) return;

  function safeUrl(value) {
    if (typeof value !== 'string') return '';
    var url = value.trim();
    return url.indexOf('https://') === 0 || url.indexOf('http://') === 0 || (url.charAt(0) === '/' && url.charAt(1) !== '/') || url.indexOf('./') === 0 || url.indexOf('../') === 0 ? url : '';
  }
  function addText(parent, tagName, className, value) {
    var node = document.createElement(tagName);
    if (className) node.className = className;
    node.textContent = value == null ? '' : String(value);
    parent.appendChild(node);
    return node;
  }
  function makeCard(item) {
    var url = safeUrl(item.file_url);
    if (!url) return null;
    var col = document.createElement('div');
    col.className = 'sw-col';
    var wrapper = document.createElement('div');
    wrapper.className = 'sw-el sw-e-card';
    var card = document.createElement('article');
    card.className = 'sw-card sw-card-shadow';
    var media = document.createElement('div');
    media.className = 'sw-card-media';
    var image = document.createElement('div');
    image.className = 'sw-download-icon';
    image.setAttribute('aria-hidden', 'true');
    image.textContent = '↓';
    media.appendChild(image);
    card.appendChild(media);
    var body = document.createElement('div');
    body.className = 'sw-card-body';
    addText(body, 'span', 'sw-tag', item.publication_type || item.file_type || 'Download');
    addText(body, 'h3', 'sw-card-title', item.file_title || 'School document');
    if (item.file_description) addText(body, 'p', '', item.file_description);
    var metadata = [];
    if (item.date_posted) metadata.push(String(item.date_posted));
    if (item.file_size) metadata.push(String(item.file_size));
    if (metadata.length) addText(body, 'p', 'sw-card-date', metadata.join(' · '));
    var link = document.createElement('a');
    link.className = 'sw-more';
    link.href = url;
    link.textContent = 'Download';
    link.setAttribute('download', '');
    link.setAttribute('aria-label', 'Download ' + (item.file_title || 'school document'));
    body.appendChild(link);
    card.appendChild(body);
    wrapper.appendChild(card);
    col.appendChild(wrapper);
    return col;
  }

  var status = document.createElement('p');
  status.className = 'sw-api-status';
  status.textContent = 'Loading school documents…';
  row.replaceChildren(status);
  fetch('/api/v1/downloads', { headers: { Accept: 'application/json' } })
    .then(function (response) {
      if (!response.ok) throw new Error('Download list request failed');
      return response.json();
    })
    .then(function (payload) {
      if (!payload || !payload.ok || !Array.isArray(payload.data)) throw new Error('Invalid downloads response');
      row.replaceChildren();
      var count = 0;
      payload.data.forEach(function (item) {
        var card = makeCard(item);
        if (card) { row.appendChild(card); count++; }
      });
      if (!count) {
        var empty = document.createElement('p');
        empty.className = 'sw-api-status';
        empty.textContent = 'There are no documents available for download right now.';
        row.appendChild(empty);
      }
    })
    .catch(function () {
      status.textContent = 'The Download Center is temporarily unavailable. Please try again later.';
      status.classList.add('is-error');
      row.replaceChildren(status);
    });
})();
