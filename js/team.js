/* Database-backed public team directory. */
(function () {
  'use strict';
  var section = document.querySelector('.x-shjjbczjan');
  if (!section) return;
  var container = section.querySelector('.sw-container');
  if (!container) return;

  // Remove the static sample Board of Governors and Teachers sections.
  document.querySelectorAll('.x-seqg1u5jw8,.x-so7jar2igf').forEach(function (node) { node.remove(); });
  var rows = Array.prototype.slice.call(container.querySelectorAll('.sw-row'));
  var headingRow = rows[0] || null;
  rows.slice(1).forEach(function (row) { row.remove(); });
  var heading = headingRow && headingRow.querySelector('.sw-h');
  if (heading) heading.textContent = 'Our Team';
  var eyebrow = headingRow && headingRow.querySelector('.sw-eyebrow');
  if (eyebrow) eyebrow.textContent = 'Meet the people behind Kakoola';

  var grid = document.createElement('div');
  grid.className = 'team-directory-grid';
  if (headingRow && headingRow.parentNode) headingRow.parentNode.insertBefore(grid, headingRow.nextSibling);
  else container.appendChild(grid);

  function status(message, isError) {
    grid.textContent = '';
    var node = document.createElement('p');
    node.className = 'team-directory-status';
    node.textContent = message;
    if (isError) node.setAttribute('role', 'alert');
    grid.appendChild(node);
  }
  function safeImage(value) {
    return typeof value === 'string' && /^(https?:\/\/|\/|\.\/|\.\.\/)/i.test(value.trim()) && !/^\/\//.test(value.trim()) ? value.trim() : '';
  }
  fetch('/api/v1/staff', { headers: { Accept: 'application/json' } })
    .then(function (response) {
      if (!response.ok) throw new Error('The team directory is temporarily unavailable.');
      return response.json();
    })
    .then(function (payload) {
      if (!payload || !payload.ok || !Array.isArray(payload.data)) throw new Error('The team directory returned an invalid response.');
      grid.textContent = '';
      if (!payload.data.length) { status('Staff profiles will appear here once they are added.'); return; }
      payload.data.forEach(function (person) {
        var card = document.createElement('article');
        card.className = 'sw-el sw-e-person team-directory-card';
        var profile = document.createElement('div');
        profile.className = 'sw-person';
        var photoWrap = document.createElement('div');
        photoWrap.className = 'sw-person-photo';
        var photo = document.createElement('img');
        photo.src = safeImage(person.s_photo_url) || 'assets/logo-a-2.png';
        photo.alt = person.s_name ? textName(person.s_name) : 'Kakoola staff member';
        photo.loading = 'lazy';
        photo.decoding = 'async';
        photoWrap.appendChild(photo);
        var name = document.createElement('h3');
        name.className = 'sw-person-name';
        name.textContent = textName(person.s_name);
        var role = document.createElement('p');
        role.className = 'sw-person-role';
        role.textContent = person.staff_role || 'Staff';
        profile.appendChild(photoWrap);
        profile.appendChild(name);
        profile.appendChild(role);
        card.appendChild(profile);
        grid.appendChild(card);
      });
    })
    .catch(function (error) { status(error.message || 'The team directory is temporarily unavailable.', true); });

  function textName(value) { return value == null || value === '' ? 'Kakoola Staff' : String(value); }
})();
