/* CMS-ready content model. Replace placeholder academic entries with school-confirmed information. */
window.KAKOOLA_COCURRICULAR_CONTENT = {
  schemaVersion: 1,
  updatedAt: null,
  intro: "School life is bigger than the classroom. Take part, try something new and build skills, friendships and memories along the way.",
  activities: [
    { id:"clubs", title:"Clubs & societies", description:"Explore interests, ask questions and learn with other students.", items:["Geography Club","Science Club"], image:"assets/img-20250625-wa0023-1536x1024.jpg", imageAlt:"Students participating in a school activity" },
    { id:"sports", title:"Sports & games", description:"Develop teamwork, discipline and healthy competition through sport.", items:["Football","Basketball","Volleyball","Chess","Table tennis","Lawn tennis","Handball"], image:"assets/img-20250625-wa0033-1024x682.jpg", imageAlt:"School sports and games" },
    { id:"performing-arts", title:"Music, dance & drama", description:"Build confidence and creative expression through performances and cultural activities.", items:["Music","Dance","Drama","Cultural Day","Inter-house performances"], image:"assets/jad-7811-1024x683.jpg", imageAlt:"Students taking part in a performance" }
  ],
  /* Illustrative placeholders only. Confirm each subject with the academic office. */
  subjects: [
    { name:"Mathematics", category:"Example — confirm" },
    { name:"English Language", category:"Example — confirm" },
    { name:"Physics", category:"Example — confirm" },
    { name:"Chemistry", category:"Example — confirm" },
    { name:"Biology", category:"Example — confirm" },
    { name:"Geography", category:"Example — confirm" },
    { name:"History", category:"Example — confirm" },
    { name:"Economics", category:"Example — confirm" }
  ],
  /* These are sample structures, not a claim that the school currently offers them. */
  combinations: [
    { name:"Science combination", description:"Example combination structure.", subjects:["Physics","Chemistry","Mathematics"], level:"Illustrative placeholder — verify availability" },
    { name:"Biological sciences", description:"Example combination structure.", subjects:["Biology","Chemistry","Mathematics"], level:"Illustrative placeholder — verify availability" },
    { name:"Humanities combination", description:"Example combination structure.", subjects:["History","Economics","Geography"], level:"Illustrative placeholder — verify availability" }
  ]
};
