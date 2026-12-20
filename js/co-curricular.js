/* CMS-friendly renderer for the Co-curricular page. */
(function () {
  "use strict";
  var content = window.KAKOOLA_COCURRICULAR_CONTENT || {};
  var byId = function (id) { return document.getElementById(id); };
  var safe = function (value) {
    return String(value == null ? "" : value).replace(/[&<>"']/g, function (ch) {
      return {"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[ch];
    });
  };
  var intro=byId("cocurricular-intro");
  if(intro) intro.textContent=content.intro || "";
  var activitiesRoot=byId("cocurricular-activities");
  if(activitiesRoot){
    activitiesRoot.innerHTML=(content.activities || []).map(function(item){
      var chips=(item.items || []).map(function(x){return "<li>"+safe(x)+"</li>";}).join("");
      var image=item.image?'<div class="sw-col"><div class="sw-el sw-e-image"><figure class="sw-figure"><img class="sw-img" src="'+safe(item.image)+'" alt="'+safe(item.imageAlt || item.title)+'" loading="lazy" decoding="async"></figure></div></div>':"";
      return '<div class="sw-row sw-gap-md sw-va-start">'+image+'<div class="sw-col"><div class="sw-el sw-e-heading"><h3 class="sw-h sw-h3">'+safe(item.title)+'</h3></div><div class="sw-el sw-e-text"><div class="sw-rich"><p>'+safe(item.description)+'</p>'+(chips?'<ul>'+chips+'</ul>':"")+'</div></div></div></div>';
    }).join("") || "<p>Activity information will be added here.</p>";
  }
  var subjectsRoot=byId("cocurricular-subjects");
  if(subjectsRoot){
    var subjects=content.subjects || [];
    subjectsRoot.innerHTML='<div class="sw-row sw-gap-md sw-va-start">'+subjects.map(function(subject){
      return '<div class="sw-col"><div class="sw-el sw-e-heading"><h3 class="sw-h sw-h3">'+safe(subject.name || subject)+'</h3></div><div class="sw-el sw-e-text"><div class="sw-rich"><p>'+(subject.category?safe(subject.category):"Subject details")+'</p></div></div></div>';
    }).join("")+'</div>';
  }
  var combinationsRoot=byId("cocurricular-combinations");
  if(combinationsRoot){
    combinationsRoot.innerHTML='<div class="sw-row sw-gap-md sw-va-start">'+(content.combinations || []).map(function(combo){
      return '<div class="sw-col"><div class="sw-el sw-e-heading"><h3 class="sw-h sw-h3">'+safe(combo.name)+'</h3></div><div class="sw-el sw-e-text"><div class="sw-rich"><p>'+safe(combo.description || "")+'</p><p><strong>Subjects:</strong> '+(combo.subjects || []).map(safe).join(" · ")+'</p><p><em>'+safe(combo.level || "Placeholder — confirm with school")+'</em></p></div></div></div>';
    }).join("")+'</div>';
  }
})();
