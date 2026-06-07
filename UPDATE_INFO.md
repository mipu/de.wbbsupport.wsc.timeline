# Timeline 6.1.1 Update - Übersicht

## Update-Paket
- **Datei:** `de.wbbsupport.wsc.timeline.6.1.1.tar.gz` (2.8 KB)
- **Version:** 6.1.1 (Update von 6.1.0)
- **Datum:** 2026-06-07

## Was wurde geändert

### 1. TimelineCategoryListPage.class.php
**Zeile 25:** Property `validSortFields` hinzugefügt
```php
public $validSortFields = ['categoryID', 'categoryName', 'position'];
```
**Grund:** Sorgt für stabilité beim Sortieren in der ACP-Kategorieliste

---

### 2. TimelineCategoryEditForm.class.php
**Zeile 9:** Import hinzugefügt
```php
use wcf\form\AbstractForm;
```

**Zeile 65:** Methode korrigiert
```php
// VORHER:
AbstractForm::save();

// NACHHER:
parent::save();
```
**Grund:** Korrekte Vererbung und Methodenaufrufe

---

### 3. TimelineEditForm.class.php
**Zeile 89:** Methode korrigiert
```php
// VORHER:
MessageForm::save();

// NACHHER:
parent::save();
```
**Grund:** Korrekte Vererbung und Methodenanwendung

---

### 4. package.xml
**Zeile 8:** Version aktualisiert
```xml
<version>6.1.1</version>
```

**Zeilen 41-46:** Update-Instruktionen hinzugefügt
```xml
<instructions type="update" fromversion="6.1.0">
    <instruction type="file"/>
    <instruction type="language"/>
</instructions>
```

---

## Installation

1. **ACP öffnen** → Pakete/Dateimanager
2. **"de.wbbsupport.wsc.timeline.6.1.1.tar.gz" hochladen**
3. **Installation durchführen**
4. **ACP neu laden** - sollte jetzt fehlerfrei funktionieren

## Was wird behoben

✅ ACP Crash bei Kategorie-Verwaltung behoben
✅ Import-Fehler in TimelineCategoryEditForm behoben  
✅ Fehlerhafte Methodenaufrufe in Edit-Forms korrigiert

## Dateien im Update-Paket

```
de.wbbsupport.wsc.timeline.6.1.1.tar.gz
├── package.xml (aktualisiert)
├── CHANGELOG.md (neu)
└── files/
    └── lib/
        └── acp/
            ├── page/
            │   └── TimelineCategoryListPage.class.php (geändert)
            └── form/
                ├── TimelineCategoryEditForm.class.php (geändert)
                └── TimelineEditForm.class.php (geändert)
```
