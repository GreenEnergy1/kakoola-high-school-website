/* Renders the Co-curricular page from a CMS-friendly content object. */
(function () {
  "use strict";
  var content = window.KAKOOLA_COCURRICULAR_CONTENT || {};
  var byId = function (id) { return document.getElementById(id); };
  var safe = function (value) {
    return String(value == null ? "" : value).replace(/[&<>"']/g, function (ch) {
      return {"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[ch];
    });
  };
  var intro = byId("cocurricular-intro");
  if (intro) intro.textContent = content.intro || "";

  var activityRoot = byId("cocurricular-activities");
  if (activityRoot) {
    var activities = Array.isArray(content.activities) ? content.activities : [];
    activityRoot.innerHTML = activities.length ? activities.map(function (item, index) {
      var items = Array.isArray(item.items) ? item.items : [];
      var image = item.image ? '<img src="' + safe(item.image) + '" alt="' + safe(item.imageAlt || item.title) + '" loading="lazy" decoding="async">' : "";
      return '<article class="cocurricular-card">' +
        '<div class="cocurricular-card-media">' + image + '<span class="cocurricular-card-number">' + safe(item.accent || String(index + 1).padStart(2, "0")) + '</span></div>' +
        '<div class="cocurricular-card-body"><h3>' + safe(item.title) + '</h3><p>' + safe(item.description) + '</p>' +
        (items.length ? '<ul class="cocurricular-tags">' + items.map(function (label) { return '<li>' + safe(label) + '</li>'; }).join("") + '</ul>' : "") +
        '</div></article>';
    }).join("") : '<p class="cocurricular-empty">Activity information will be added by the school.</p>';
  }

  var subjectsRoot = byId("cocurricular-subjects");
  if (subjectsRoot) {
    var subjects = Array.isArray(content.subjects) ? content.subjects : [];
    subjectsRoot.innerHTML = subjects.length
      ? '<ul class="cocurricular-subject-list">' + subjects.map(function (subject) {
          var name = typeof subject === "string" ? subject : subject.name;
          var group = typeof subject === "string" ? "" : subject.category;
          return '<li><span>' + safe(name) + '</span>' + (group ? '<small>' + safe(group) + '</small>' : '') + '</li>';
        }).join("") + '</ul>'
      : '<div class="cocurricular-empty-panel"><span class="cocurricular-empty-mark" aria-hidden="true">＋</span><div><h3>Subject list being updated</h3><p>The school’s confirmed subject list will appear here. Please contact the office if you need current subject guidance.</p></div></div>';
  }

  var combinationsRoot = byId("cocurricular-combinations");
  if (combinationsRoot) {
    var combinations = Array.isArray(content.combinations) ? content.combinations : [];
    combinationsRoot.innerHTML = combinations.length
      ? combinations.map(function (combo, index) {
          var subjects = Array.isArray(combo.subjects) ? combo.subjects : [];
          return '<article class="cocurricular-combination-card"><span class="cocurricular-combination-index">' + String(index + 1).padStart(2, "0") + '</span><h3>' + safe(combo.name) + '</h3>' +
            (combo.description ? '<p>' + safe(combo.description) + '</p>' : '') +
            (subjects.length ? '<ul>' + subjects.map(function (subject) { return '<li>' + safe(subject) + '</li>'; }).join("") + '</ul>' : '') +
            (combo.level ? '<small>' + safe(combo.level) + '</small>' : '') + '</article>';
        }).join("")
      : '<div class="cocurricular-empty-panel cocurricular-combinations-empty"><span class="cocurricular-empty-mark" aria-hidden="true">↗</span><div><h3>Combinations coming soon</h3><p>We’ll publish the available combinations here after they have been verified by the academic office.</p></div></div>';
  }
})();
