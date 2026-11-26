# E-portfolio – Ahmad Hafdhalli

E-portfolio CAM L3 FISA, semestre 5, module 1 (ENSEEIHT, 2026-2027). C'est un site statique en HTML, CSS et un peu de JavaScript, publié avec GitHub Pages.

## Structure

| Fichier | Rôle |
|---|---|
| `index.html` … `civic-engagement.html` | Les 6 onglets : Welcome · Projects · Career · Mobility · Passions · Civic Engagement |
| `config.js` | **Le seul fichier à modifier** : UVP, LinkedIn, vidéo du pitch, inspirations, Civic Engagement |
| `assets/docs/` | CV (EN, FR), lettres (EN, FR) et offre Bombardier en PDF |
| `latex/` | Sources LaTeX des CV et des lettres (`pdflatex cv_fr.tex`, etc.), ainsi que le CV Overleaf d’origine dans `latex/original/` |
| `check.sh` | Vérification finale : tout ce qui manque s'affiche en **rouge** |
| `add-pitch.sh` / `add-pitch.ps1` | Ajout de la vidéo du pitch (Linux/macOS ou Windows) |

## Ajouter la vidéo du pitch (3 lignes)

1. Avec un fichier : `./add-pitch.sh mon_pitch.mp4`. Le script compresse la vidéo (H.264, 720p, moins de 90 Mo), la copie, met à jour `config.js`, puis fait le commit et le push.
2. Avec YouTube (en « non répertorié ») : `./add-pitch.sh "https://youtu.be/XXXXXXXXXXX"`. Le script met à jour `config.js`, fait le commit et le push, et le lien est converti automatiquement en lecteur intégré.
3. Sous Windows, même chose avec `.\add-pitch.ps1 mon_pitch.mp4`. Ensuite, lance `./check.sh https://<pseudo>.github.io/<repo>/` pour vérifier.

### Rappel pour le pitch

- **3 minutes ± 30 s, en anglais.**
- Plan **Now – Past – Future**.
- Les **3 mobilités** et les **2 inspirations**.
- Les **prochaines étapes à 6-12 mois**.
- Terminer sur l'**UVP** : *"I connect physical measurement and numerical simulation to build CFD tools that engineers can trust."*
- ⚠️ Un pitch **lu ou récité = 0/20**. Parle naturellement, avec tes propres mots.

## Vérifier

```bash
./check.sh                                   # vérifications locales
./check.sh https://<pseudo>.github.io/<repo>/  # + code HTTP 200 sur chaque page et chaque PDF
```

## Crédits photos (onglet Passions, via Wikimedia Commons)

- Basketball : Ildar Sagdejev (Specious), CC BY-SA 4.0
- PC hardware : BornaKia, CC BY-SA 4.0
- Manette : Evan-Amos, domaine public

Logos (page Welcome) : Naval Group (Wikimedia Commons) et Toulouse INP-ENSEEIHT (site officiel enseeiht.fr), utilisés uniquement pour indiquer mon école et mon entreprise.

Les schémas des projets sont des SVG dessinés pour ce site.
