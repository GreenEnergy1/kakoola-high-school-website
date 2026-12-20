/* CMS-friendly renderer using the site's native Ashlit components and styles. */
(function () {
  "use strict";
  var content = window.KAKOOLA_COCURRICULAR_CONTENT || {};
  var byId = function (id) { return document.getElementById(id); };
  var safe = function (value) {
    return String(value == null ? "" : value).replace(/[&<>"']/g, function (ch) {
      return {"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[ch];
    });
  };
  var span = 'style="--span:4;--span-t:6;--span-m:12"';
  var twoSpan = 'style="--span:6;--span-t:6;--span-m:12"';

  var intro = byId("cocurricular-intro");
  if (intro && content.intro) intro.textContent = content.intro;

  var activitiesRoot = byId("cocurricular-activities");
  if (activitiesRoot) {
    var activities = Array.isArray(content.activities) ? content.activities : [];
    activitiesRoot.innerHTML = activities.length
      ? '<div class="sw-row sw-gap-md sw-va-stretch">' + activities.map(function (item) {
          var items = Array.isArray(item.items) ? item.items : [];
          var image = item.image
            ? '<div class="sw-card-media"><img src="' + safe(item.image) + '" alt="' + safe(item.imageAlt || item.title) + '" loading="lazy" decoding="async"></div>'
            : "";
          return '<div class="sw-col" ' + span + '><article class="sw-card sw-card-shadow">' + image +
            '<div class="sw-card-body"><span class="sw-tag">Co-curricular</span><h3 class="sw-card-title">' + safe(item.title) + '</h3>' +
            '<p>' + safe(item.description) + '</p>' +
            (items.length ? '<div class="sw-rich"><ul>' + items.map(function (label) { return '<li>' + safe(label) + '</li>'; }).join("") + '</ul></div>' : "") +
            '</div></article></div>';
        }).join("") + '</div>'
      : '<div class="sw-row"><div class="sw-col" ' + twoSpan + '><div class="sw-bordered"><div class="sw-el sw-e-text"><div class="sw-rich"><p>Activity information will be added by the school.</p></div></div></div></div></div>';
  }

  var subjectsRoot = byId("cocurricular-subjects");
  if (subjectsRoot) {
    var subjects = Array.isArray(content.subjects) ? content.subjects : [];
    subjectsRoot.innerHTML = subjects.length
      ? '<div class="sw-row sw-gap-md sw-va-stretch">' + subjects.map(function (subject) {
          var name = typeof subject === "string" ? subject : subject.name;
          var category = typeof subject === "string" ? "" : subject.category;
          return '<div class="sw-col" ' + twoSpan + '><div class="sw-card sw-card-border"><div class="sw-card-body"><h3 class="sw-card-title">' + safe(name) + '</h3>' +
            (category ? '<span class="sw-tag">' + safe(category) + '</span>' : '') +
            '</div></div></div>';
        }).join("") + '</div>'
      : '<div class="sw-row"><div class="sw-col"><div class="sw-bordered"><div class="sw-el sw-e-heading"><h3 class="sw-h sw-h3">Subject List Being Updated</h3></div><div class="sw-el sw-e-text"><div class="sw-rich"><p>The school’s confirmed subject list will appear here. Please contact the office if you need current subject guidance.</p></div></div></div></div></div>';
  }

  var combinationsRoot = byId("cocurricular-combinations");
  if (combinationsRoot) {
    var combinations = Array.isArray(content.combinations) ? content.combinations : [];
    combinationsRoot.innerHTML = combinations.length
      ? '<div class="sw-row sw-gap-md sw-va-stretch">' + combinations.map(function (combo) {
          var comboSubjects = Array.isArray(combo.subjects) ? combo.subjects : [];
          return '<div class="sw-col" ' + span + '><article class="sw-card sw-card-border"><div class="sw-card-body">' +
            '<span class="sw-tag">' + safe(combo.level || "A-Level") + '</span><h3 class="sw-card-title">' + safe(combo.name) + '</h3>' +
            (combo.description ? '<p>' + safe(combo.description) + '</p>' : '') +
            (comboSubjects.length ? '<div class="sw-rich"><p><strong>Subjects</strong></p><ul>' + comboSubjects.map(function (subject) { return '<li>' + safe(subject) + '</li>'; }).join("") + '</ul></div>' : '') +
            '</div></article></div>';
        }).join("") + '</div>'
      : '<div class="sw-row"><div class="sw-col"><div class="sw-bordered"><div class="sw-el sw-e-heading"><h3 class="sw-h sw-h3">Combinations Coming Soon</h3></div><div class="sw-el sw-e-text"><div class="sw-rich"><p>We’ll publish the available combinations here after they have been verified by the academic office.</p></div></div></div></div></div>';
  }
})();