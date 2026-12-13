# SUMIT-Books: סקיל לשימוש יעיל ב-MCP של SUMIT Books

סקיל ל-Claude שעוזר לעבוד עם ה-MCP של סאמיט: רצפי קריאות קצרים, פחות טוקנים, ואישור לפני כל פעולה בלתי הפיכה (הפקת מסמך, חיוב).

## התקנה

**Claude Code:**
```
/plugin marketplace add yefraim85/SUMIT-Books
/plugin install sumit-books@sumit-books
```

כדי לקבל עדכונים אוטומטית: `/plugin` ← Marketplaces ← לבחור את ה-marketplace ← Enable auto-update. (ב-marketplace שאינו של Anthropic זה כבוי כברירת מחדל.) בלי זה, מעדכנים ידנית עם `/plugin marketplace update`.

**claude.ai / Claude Desktop:** מורידים את התיקייה `skills/sumit-books`, מכווצים ל-zip ומעלים ב-Settings → Capabilities → Skills. שם אין עדכון אוטומטי: כל גרסה חדשה מעלים מחדש.

צריך גם את ה-connector של SUMIT Books מחובר ומאומת.

## משוב

כשמשהו לא עובד כמו שצריך, Claude יציע לשלוח משוב אנונימי. המשוב נפתח כ-Issue ציבורי ברפו הזה, בלי שמות, סכומים או מספרים מזהים. אפשר גם לפתוח Issue ידנית: [Skill feedback](https://github.com/yefraim85/SUMIT-Books/issues/new?template=skill-feedback.yml).

## מבנה

| נתיב | מה יש שם |
|---|---|
| `skills/sumit-books/SKILL.md` | הסקיל: כללים ומפת תהליכים |
| `skills/sumit-books/references/` | פירוט לפי נושא, נטען רק כשצריך |
| `.github/ISSUE_TEMPLATE/skill-feedback.yml` | טופס המשוב |
| `.github/workflows/weekly-feedback-review.yml` | סקירה שבועית של המשוב, פותחת PR לאישור |
| `maintenance/weekly-feedback-review.md` | ההנחיות ל-Claude בסקירה השבועית |
| `evals/cases.json` | סט בדיקות לפני מיזוג שינויים |
| `docs/mcp-server-guidelines.md` | הנחיות פיתוח לשרת ה-MCP: ממצאים מהמיפוי, תעדוף, וזיהוי Biz/Books |
| `maintenance/server-instructions.md` | איך השרת מודיע על גרסה חדשה של הסקיל |
| `.github/workflows/check-skill-version.yml` | חוסם PR שמשנה את הסקיל בלי לעדכן גרסה |

---

# SUMIT-Books: Claude skill for the SUMIT Books MCP

Install in Claude Code with `/plugin marketplace add yefraim85/SUMIT-Books` then `/plugin install sumit-books@sumit-books`. Feedback is opt-in, anonymized, and lands as public issues here; a weekly job proposes skill updates as pull requests for human review.
