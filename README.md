# תיק עבודות (portfolio)

הדף הציבורי. **לא עורכים את `index.html` ביד** — הוא נבנה מחדש בכל פעם.

```
portfolio/
├── data/portfolio.json     ← מקור האמת: שם, קשר, עבודות, הגישה, אודות
├── index.template.html     ← העיצוב (HTML/CSS). כאן נוגעים רק בשביל לשנות מראה
├── index.html              ← נוצר. לא לערוך.
├── deploy.sh               ← מפרסם ל-GitHub Pages
├── preview.sh              ← בנייה + תצוגה מקומית
└── .nojekyll               ← חובה ל-GitHub Pages (בלי זה קבצים עם קו תחתון נשברים)
```

## לעדכן את הדף

```bash
cd ~/Screenplay
python3 tools/portfolio.py build     # data/portfolio.json -> index.html
python3 tools/portfolio.py check     # מה עוד צריך ערך אמיתי לפני פרסום
python3 tools/portfolio.py ls        # איזו עבודה מגיעה מאיזו תיקייה
```

`build` נכשל בכוונה אם נשארו `{{ }}` לא ממומשים או אלמנטים ריקים, ומדפיס רשימת
`TODO` שעוד לא הוחלפו. פרסום נחסם כל עוד יש placeholders.

## להוסיף עבודה

מוסיפים אובייקט אחד למערך `works` ב-`data/portfolio.json`:

```json
{
  "title": "שם בעברית",
  "title_latin": "Latin Title",
  "type": "סרט קצר",
  "year": "2027",
  "facts": ["14 עמודים", "טיוטה שלישית"],
  "status": "ready",
  "status_text": "מוכן",
  "logline": "משפט אחד: דמות, רצון, מכשול.",
  "logline_source": "canon",
  "project": "02_drafts/שם-התיקייה"
}
```

`status` הוא `ready` (מודגש בזהב), `draft` או `idea`.
`logline_source`: `canon` = אושר על ידי גילן, `proposal` = הוצע על ידי סוכן וממתין לאישור.
`build` מדפיס את כל ה-`proposal` כדי שאף שורה מומצאת לא תעלה לאוויר בשקט.

## לפרסם

```bash
cd ~/Screenplay/portfolio
./deploy.sh          # בונה, בודק, דוחף ל-<user>.github.io, מדליק Pages
```

אם אין חיבור ל-GitHub, הסקריפט ידפיס בדיוק מה להריץ (`gh auth login`) וייצא בלי לפרסם.
כתובת האתר תופיע בסוף הריצה ובדרך כלל פעילה תוך דקה-שתיים.

## תצוגה מקומית

```bash
./preview.sh         # http://127.0.0.1:8123
open index.html      # גם file:// עובד — הדף עצמאי, בלי fetch ובלי build בצד הלקוח
```

## מה נכון לדף הזה

- **התוכן סטטי לחלוטין** — אין JS שתלוי ברשת, אין fetch. עובד גם בלי JavaScript,
  נדפס ל-PDF נקי (Ctrl/Cmd-P), ומצטלם יפה בכל דפדפן.
- **RTL מלא**: `dir="rtl"` על `<html>`, פונטים עבריים (Frank Ruhl Libre + Heebo)
  עם נפילה לפונטים של המערכת.
- **אנימציה היא תוספת בלבד**: המחלקה `anim` נוספת מ-JS, ולכן בלי JS הכל נראה.
- **לא מפרסמים תסריטים מלאים** — הדף הוא תקציר; קבצים נשלחים לפי בקשה.
