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
    role: "Teacher, Physical Measurements department",
    company: "IUT Paul Sabatier, Toulouse",
    why: "He guided me on the academic side. He showed me that a measurement only makes sense when you compare it with a model, and he pushed me to aim higher, towards an engineering school and apprenticeship. His way of explaining physics with real experiments is something I want to keep in my own work.",
    linkedin: "https://www.linkedin.com/in/bastien-lachevre-dufau-6b6b00176/",
    photo: ""
  },
  inspiration2: {
    name: "Florence Oms",
    role: "Teacher, Physical Measurements department",
    company: "IUT Paul Sabatier, Toulouse",
    why: "She guided me on the human side. She took time to listen when I had doubts about my path, and helped me trust myself. She showed me that you can be demanding and kind at the same time, and that being a good engineer is also about how you work with people.",
    linkedin: "https://www.linkedin.com/in/florence-oms-07a6b964/",
    photo: ""
  },

  // Civic Engagement tab (CAM Semester 5 Module 2 + CE hours).
  civicEngagement: {
    intro: "Civic engagement, for me, means giving some of my time to help other people find their way, and helping my company build a shared quality culture. Here are the two actions I took part in this year, for about 4 hours in total.",
    totalHours: "about 4 hours (about 2 hours per action)",
    activities: [
      {
        organisation: "Middle school pupils (collège), Toulouse area",
        role: "Volunteer mentor for career guidance",
        dates: "2026 – 2027 school year",
        hours: "about 2",
        actions: [
          "Met pupils aged 13 to 15 who had no clear idea of what they wanted to do later, in small groups and one to one.",
          "Told them about my own path: a technical two-year degree (DUT), a lab internship at CNRS, then an engineering school as an apprentice. I wanted them to see that there is more than one road to a job you like.",
          "Explained what apprenticeship is in practice: the rhythm between school and company, the salary, the responsibilities.",
          "Helped them list what they enjoy at school and outside, and link it to real jobs and training (vocational, technological or general high school, BUT, engineering schools).",
          "Showed simple physics experiments with temperature sensors to make science more concrete."
        ],
        learnt: "Explaining my job to a 14-year-old is harder than explaining it to an engineer. I had to use simple words and real examples, and above all listen more than I talked. It reminded me that I was in their place a few years ago, without a clear idea, and that one good conversation with the right person can change a path, like my teachers did for me. It also made me more confident when I speak in public, which helps me for my pitch and for meetings at work."
      },
      {
        organisation: "Naval Group",
        role: "Participant in a quality culture workshop",
        dates: "2026 – 2027",
        hours: "about 2",
        actions: [
          "Took part in a collective workshop on quality with employees from different teams and jobs.",
          "Worked in small groups on real-life situations: how a small mistake can spread along a process, why we write things down, how to report a problem without blaming people.",
          "Shared my point of view from metrology: calibration, traceability and the idea that every result comes with an uncertainty.",
          "Brought back simple good practices to my daily work: checklists, version control of my scripts, clear notes on how each result was produced."
        ],
        learnt: "Quality is not only a department, it is a habit that everybody shares. Talking with people from other jobs showed me how my small daily choices (a clear file name, a checked script, a written assumption) have an effect on the whole chain. For simulation it is the same: a result that nobody can reproduce or check is not worth much. I now see quality as a way to respect the work of my colleagues, not as extra paperwork."
      }
    ]
  }
};
