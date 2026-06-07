# Timeline Plugin - Changelog

## Version 6.1.1 (2026-06-07) - Bugfix

### Behobene Fehler

1. **ACP Crash bei Kategorie-Verwaltung**
   - Problem: `TimelineCategoryListPage` war nicht korrekt konfiguriert
   - Lösung: Hinzufügen der `validSortFields` Property
   - Datei: `files/lib/acp/page/TimelineCategoryListPage.class.php`

2. **Import-Fehler in TimelineCategoryEditForm**
   - Problem: `AbstractForm` war nicht importiert
   - Lösung: Import von `wcf\form\AbstractForm` hinzugefügt
   - Datei: `files/lib/acp/form/TimelineCategoryEditForm.class.php`

3. **Fehlerhafte Methodenaufrufe in EditForms**
   - Problem: Statische Methodenaufrufe statt `parent::`
   - Lösung: `AbstractForm::save()` und `MessageForm::save()` durch `parent::save()` ersetzt
   - Dateien: 
     - `files/lib/acp/form/TimelineCategoryEditForm.class.php`
     - `files/lib/acp/form/TimelineEditForm.class.php`

### Geänderte Dateien

- `files/lib/acp/page/TimelineCategoryListPage.class.php`
- `files/lib/acp/form/TimelineCategoryEditForm.class.php`
- `files/lib/acp/form/TimelineEditForm.class.php`
- `package.xml` (Version erhöht auf 6.1.1)

### Installation des Updates

1. Update im ACP hochladen
2. Installation durchführen
3. ACP sollte nun wieder einwandfrei funktionieren
