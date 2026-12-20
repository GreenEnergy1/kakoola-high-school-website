/* Database-backed team page, preserving the Ashlit section structure. */
(function () {
  'use strict';
  var adminSection = document.querySelector('.x-shjjbczjan');
  var teachersSection = document.querySelector('.x-so7jar2igf');
  if (!adminSection || !teachersSection) return;

  // The Board of Governors sample content has no corresponding public data table.
  var sampleBoard = document.querySelector('.x-seqg1u5jw8');
  if (sampleBoard) sampleBoard.remove();

  function safeImage(value) {
    if (typeof value !== 'string' || !value.trim()) return '';
    var url = value.trim();
    if (/^https?:\/\//i.test(url) || /^(\/|\.\/|\.\.\/)/.test(url)) {
      return /^\/\//.test(url) || /^(javascript|data):/i.test(url) ? '' : url;
    }
    // Older records sometimes store only the image filename.
    if (/^[a-z0-9_.-]+\.(?:png|jpe?g|webp|gif)$/i.test(url)) return 'assets/' + url;
    return '';
  }
  function initials(name) {
    return String(name || 'Staff').trim().split(/\s+/).slice(0, 2).map(function (part) {
      return part.charAt(0).toUpperCase();
    }).join('') || 'KS';
  }
  function configureSection(section, title, people) {
    var container = section.querySelector('.sw-container');
    if (!container) return;
    var rows = Array.prototype.slice.call(container.querySelectorAll(':scope > .sw-row'));
    var headingRow = rows[0] || null;
    rows.slice(1).forEach(function (row) { row.remove(); });
    var heading = headingRow && headingRow.querySelector('.sw-h2, .sw-h');
    if (heading) heading.textContent = title;

    var grid = document.createElement('div');
    grid.className = 'team-directory-grid';
    grid.setAttribute('aria-label', title);
    if (headingRow && headingRow.parentNode) headingRow.parentNode.insertBefore(grid, headingRow.nextSibling);
    else container.appendChild(grid);

    if (!people.length) {
      var empty = document.createElement('p');
      empty.className = 'team-directory-status';
      empty.textContent = 'Profiles will appear here as staff details are added.';
      grid.appendChild(empty);
      return;
    }
    people.forEach(function (person) {
      var card = document.createElement('article');
      card.className = 'team-directory-card';
      var portrait = document.createElement('div');
      portrait.className = 'team-directory-photo';
      var photoUrl = safeImage(person.s_photo_url);
      if (photoUrl) {
        var image = document.createElement('img');
        image.src = photoUrl;
        image.alt = String(person.s_name || 'Kakoola staff member');
        image.loading = 'lazy';
        image.decoding = 'async';
        image.onerror = function () {
          image.remove();
          portrait.textContent = initials(person.s_name);
          portrait.classList.add('is-placeholder');
        };
        portrait.appendChild(image);
      } else {
        portrait.textContent = initials(person.s_name);
        portrait.classList.add('is-placeholder');
      }
      var name = document.createElement('h3');
      name.className = 'team-directory-name';
      name.textContent = person.s_name || 'Kakoola Staff';
      var role = document.createElement('p');
      role.className = 'team-directory-role';
      role.textContent = person.staff_role || (Number(person.is_administrator) === 1 ? 'School Administration' : 'Teaching Staff');
      card.appendChild(portrait);
      card.appendChild(name);
      card.appendChild(role);
      grid.appendChild(card);
    });
  }

  function showError(message) {
    [adminSection, teachersSection].forEach(function (section) {
      var container = section.querySelector('.sw-container');
      if (!container) return;
      var status = document.createElement('p');
      status.className = 'team-directory-status';
      status.setAttribute('role', 'alert');
      status.textContent = message;
      container.appendChild(status);
    });
  }

  fetch('/api/v1/staff', { headers: { Accept: 'application/json' } })
    .then(function (response) {
      if (!response.ok) throw new Error('The staff directory is temporarily unavailable.');
      return response.json();
    })
    .then(function (payload) {
      if (!payload || !payload.ok || !Array.isArray(payload.data)) throw new Error('The staff directory returned an invalid response.');
      var administrators = payload.data.filter(function (person) { return Number(person.is_administrator) === 1; });
      var teachers = payload.data.filter(function (person) { return Number(person.is_administrator) !== 1; });
      configureSection(adminSection, 'Administration', administrators);
      configureSection(teachersSection, 'Teachers', teachers);
    })
    .catch(function (error) { showError(error.message || 'The staff directory is temporarily unavailable.'); });
})();
