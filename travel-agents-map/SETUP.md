# חיבור מאגר נתונים וכניסה (Supabase)

1. נכנסים ל-supabase.com, פותחים חשבון חינמי ויוצרים Project חדש.
2. **SQL Editor**: מדביקים את התוכן של `setup.sql` ולוחצים Run.
3. **Authentication → Sign In / Providers → Email**: מכבים Confirm email, ומכבים "Allow new users to sign up".
   אפשר גם להגדיר שם אורך סיסמה מינימלי.
4. **Authentication → Users → Add user → Create new user**:
   - Email: `admin@agentsmap.app` (שם המשתמש הוא החלק לפני ה-@)
   - Password: הסיסמה שבחרתם
   - מסמנים Auto Confirm User
5. **Project Settings → API**: מעתיקים את Project URL ואת המפתח `anon public`
   ומדביקים אותם ב-`config.js`.

כל מכשיר שמתחבר פעם אחת זוכר את המשתמש, עד לכפתור "יציאה".
המפתח `anon` ציבורי מטבעו. ההגנה על הנתונים נעשית בטבלה (RLS), ולכן אין לשים סיסמאות בקוד.
