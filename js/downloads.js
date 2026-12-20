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

  var previewModal;
  function ensurePreviewModal() {
    if (previewModal) return previewModal;
    previewModal = document.createElement('div');
    previewModal.className = 'download-preview-modal';
    previewModal.setAttribute('role', 'dialog');
    previewModal.setAttribute('aria-modal', 'true');
    previewModal.setAttribute('aria-labelledby', 'download-preview-title');
    previewModal.setAttribute('aria-hidden', 'true');
    previewModal.innerHTML =
      '<div class="download-preview-backdrop" data-preview-close></div>' +
      '<div class="download-preview-panel">' +
        '<div class="download-preview-header">' +
          '<h2 id="download-preview-title">Document preview</h2>' +
          '<button type="button" class="download-preview-close" aria-label="Close preview" data-preview-close>&times;</button>' +
        '</div>' +
        '<div class="download-preview-frame-wrap"><iframe class="download-preview-frame" title="Document preview"></iframe></div>' +
      '</div>';
    document.body.appendChild(previewModal);
    previewModal.querySelectorAll('[data-preview-close]').forEach(function (button) {
      button.addEventListener('click', closePreview);
    });
    return previewModal;
  }
  function openPreview(url, title) {
    var modal = ensurePreviewModal();
    modal.querySelector('#download-preview-title').textContent = title;
    modal.querySelector('iframe').src = url;
    modal.classList.add('is-open');
    modal.setAttribute('aria-hidden', 'false');
    document.body.classList.add('download-preview-open');
    modal.querySelector('.download-preview-close').focus();
  }
  function closePreview() {
    if (!previewModal) return;
    previewModal.classList.remove('is-open');
    previewModal.setAttribute('aria-hidden', 'true');
    previewModal.querySelector('iframe').src = 'about:blank';
    document.body.classList.remove('download-preview-open');
  }
  document.addEventListener('keydown', function (event) {
    if (event.key === 'Escape' && previewModal && previewModal.classList.contains('is-open')) closePreview();
  });

  function makeCard(item) {
    var url = safeUrl(item.file_url);
    if (!url) return null;
    var col = document.createElement('div');
    col.className = 'sw-col downloads-grid-item';
    col.style.setProperty('--span', '4');
    col.style.setProperty('--span-t', '6');
    col.style.setProperty('--span-m', '12');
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
    var metadata = document.createElement('div');
    metadata.className = 'download-meta';
    if (item.date_posted) {
      var date = new Date(String(item.date_posted).replace(' ', 'T'));
      var dateLabel = isNaN(date.getTime())
        ? String(item.date_posted)
        : date.toLocaleDateString(undefined, { year: 'numeric', month: 'short', day: 'numeric' });
      addText(metadata, 'span', 'download-meta-date', dateLabel);
    }
    if (item.file_size != null && item.file_size !== '') {
      var size = Number(item.file_size);
      var sizeLabel = String(item.file_size);
      if (Number.isFinite(size) && size >= 0) {
        var units = ['B', 'KB', 'MB', 'GB'];
        var unit = 0;
        while (size >= 1024 && unit < units.length - 1) { size /= 1024; unit++; }
        sizeLabel = (unit === 0 ? size : size.toFixed(size >= 10 ? 0 : 1)) + ' ' + units[unit];
      }
      addText(metadata, 'span', 'download-meta-size', sizeLabel);
    }
    if (metadata.childNodes.length) body.appendChild(metadata);
    var actions = document.createElement('div');
    actions.className = 'download-actions';

    var preview = document.createElement('button');
    preview.className = 'download-preview';
    preview.type = 'button';
    preview.textContent = 'Preview';
    preview.setAttribute('aria-label', 'Preview ' + (item.file_title || 'school document'));
    preview.addEventListener('click', function () {
      openPreview(url, item.file_title || 'School document');
    });
    actions.appendChild(preview);

    var link = document.createElement('a');
    link.className = 'sw-more';
    link.href = url;
    link.textContent = 'Download';
    link.setAttribute('download', '');
    link.setAttribute('aria-label', 'Download ' + (item.file_title || 'school document'));
    actions.appendChild(link);
    body.appendChild(actions);
    card.appendChild(body);
    wrapper.appendChild(card);
    col.appendChild(wrapper);
    return col;
  }

  row.classList.add('downloads-grid');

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
