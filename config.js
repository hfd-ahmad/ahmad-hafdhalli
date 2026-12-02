/* ==========================================================================
   e-portfolio configuration: the ONLY place to edit these values.
   Empty fields are hidden on the site and reported in red by ./check.sh
   ========================================================================== */
window.CONFIG = {
  name: "Ahmad Hafdhalli",

  // Unique Value Proposition (English). Used everywhere on the site.
  uvp: "I connect physical measurement and numerical simulation to build CFD tools that engineers can trust.",

  linkedin: "https://linkedin.com/in/ahmad-hafdhalli",
  email: "hafdhallia@gmail.com",

  // Pitch video: local file (e.g. "assets/video/pitch.mp4")
  // OR an unlisted YouTube link (https://youtu.be/... or https://www.youtube.com/watch?v=...).
  // Use ./add-pitch.sh to fill it automatically.
  pitchVideo: "assets/video/pitch.mp4",

  // "My inspirations" (Career tab). photo = relative path (e.g. "assets/img/inspirations/bastien.jpg"),
  // leave it empty to show the initials instead.
  inspiration1: {
    name: "Bastien Lachevre-Dufau",
    role: "",
    company: "",
    why: "",
    linkedin: "https://www.linkedin.com/in/bastien-lachevre-dufau-6b6b00176/",
    photo: ""
  },
  inspiration2: {
    name: "Florence Oms",
    role: "",
    company: "",
    why: "",
    linkedin: "https://www.linkedin.com/in/florence-oms-07a6b964/",
    photo: ""
  },

  // Civic Engagement tab (CAM Semester 5 Module 2 + CE hours).
  civicEngagement: {
    intro: "Civic engagement, for me, means giving some of my time to help other people find their way, and helping my company build a shared quality culture. Here are the two actions I took part in this year.",
    totalHours: "",
    activities: [
      {
        organisation: "Middle school pupils (collège), Toulouse area",
        role: "Volunteer mentor for career guidance",
        dates: "2026 – 2027 school year",
        hours: "",
        actions: [
          "Met pupils aged 13 to 15 who had no clear idea of what they wanted to do later, in small groups and one to one.",
          "Told them about my own path: a technical two-year degree (DUT), a lab internship at CNRS, then an engineering school as an apprentice. I wanted them to see that there is more than one road to a job you like.",
          "Explained what apprenticeship is in practice: the rhythm between school and company, the salary, the responsibilities.",
          "Helped them list what they enjoy at school and outside, and link it to real jobs and training (vocational, technological or general high school, BUT, engineering schools).",
          "Showed simple physics experiments with temperature sensors to make science more concrete."
        ],
        learnt: "Explaining my job to a 14-year-old is harder than explaining it to an engineer. I had to use simple words, real examples and listen more than I talked. It is also a good exercise for my pitch."
      },
      {
        organisation: "Naval Group",
        role: "Participant in a quality culture workshop",
        dates: "2026 – 2027",
        hours: "",
        actions: [
          "Took part in a collective workshop on quality with employees from different teams and jobs.",
          "Worked in small groups on real-life situations: how a small mistake can spread along a process, why we write things down, how to report a problem without blaming people.",
          "Shared my point of view from metrology: calibration, traceability and the idea that every result comes with an uncertainty.",
          "Brought back simple good practices to my daily work: checklists, version control of my scripts, clear notes on how each result was produced."
        ],
        learnt: "Quality is not only a department, it is a habit that everybody shares. For simulation it is the same: a result that nobody can reproduce is not worth much."
      }
    ]
  }
};
