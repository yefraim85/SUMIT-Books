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

## עדכונים, משוב ובקשות לשיפור

- **עדכונים:** פעם בשיחה הסקיל בודק אם יש גרסה חדשה (קובץ קטן, `latest.json`) ומציע לעדכן. העדכון מתבצע רק באישורך: ב-Claude Code אוטומטית, ב-claude.ai Claude מכין קובץ להעלאה.
- **דיווח על תקלה או בקשה לשיפור:** כשמשהו לא עבד או לא נתמך, Claude יציע פעם אחת לשלוח דיווח אנונימי או בקשה לשיפור. אפשר גם פשוט לכתוב לו "יש לי הצעה לשיפור הסקיל". הכל נפתח כ-Issue ציבורי ברפו הזה, בלי שמות, סכומים או מספרים מזהים, ורק אחרי שלחצת שליחה.
- ידנית: [דיווח על תקלה](https://github.com/yefraim85/SUMIT-Books/issues/new?template=skill-feedback.yml) · [בקשה לשיפור](https://github.com/yefraim85/SUMIT-Books/issues/new?template=skill-request.yml)

## מבנה

| נתיב | מה יש שם |
|---|---|
| `skills/sumit-books/SKILL.md` | הסקיל: כללים ומפת תהליכים |
| `skills/sumit-books/references/` | פירוט לפי נושא, נטען רק כשצריך |
| `.github/ISSUE_TEMPLATE/` | טפסי דיווח תקלה ובקשה לשיפור |
| `latest.json` | הגרסה העדכנית והערות שינוי, שהסקיל המותקן משווה אליהן |
| `skills/sumit-books/scripts/update.sh` | עדכון עצמי של תיקיית הסקיל |
| `.github/workflows/weekly-feedback-review.yml` | סקירה שבועית של המשוב, פותחת PR לאישור |
| `maintenance/weekly-feedback-review.md` | ההנחיות ל-Claude בסקירה השבועית |
| `evals/cases.json` | סט בדיקות לפני מיזוג שינויים |
| `docs/mcp-server-guidelines.md` | הנחיות פיתוח לשרת ה-MCP: ממצאים מהמיפוי, תעדוף, וזיהוי Biz/Books |
| `maintenance/server-instructions.md` | איך השרת מודיע על גרסה חדשה של הסקיל |
| `.github/workflows/check-skill-version.yml` | חוסם PR שמשנה את הסקיל בלי לעדכן גרסה |

---

# SUMIT-Books: Claude skill for the SUMIT Books MCP

Install in Claude Code with `/plugin marketplace add yefraim85/SUMIT-Books` then `/plugin install sumit-books@sumit-books`. Feedback is opt-in, anonymized, and lands as public issues here; a weekly job proposes skill updates as pull requests for human review.
