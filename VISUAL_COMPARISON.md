# 📱 Visual Comparison - Mobile vs Widescreen

## Film Page - Mobile View
```
┌─────────────────────────────────┐
│  Now Showing             [≡]   │  ← AppBar
├─────────────────────────────────┤
│                                 │
│  ┌───────────────────────────┐  │
│  │    [Film Image]           │  │  ← Full width card
│  ├───────────────────────────┤  │
│  │ Film Name                 │  │
│  │ 📅 2024                   │  │
│  │ ⭐ 8.5                    │  │
│  │ 💰 Rp 50.000             │  │
│  │                           │  │
│  │ [Buy] [Edit] [Delete]   │  │  ← Compact buttons
│  └───────────────────────────┘  │
│                                 │
│  ┌───────────────────────────┐  │
│  │    [Film Image]           │  │  ← Another card
│  ├───────────────────────────┤  │
│  │ Another Film              │  │
│  │ ...                       │  │
│  └───────────────────────────┘  │
│                                 │
│                      [+ Add Film] ← Floating button
└─────────────────────────────────┘
```

**Karakteristik:**
- Layout: ListView (1 kolom)
- Card: Vertikal dengan image atas
- Buttons: 3 button kecil horizontal di bawah
- Spacing: 12px
- FAB: Extended dengan label

---

## Film Page - Widescreen View
```
┌─────────────────────────────────────────────────────────────────┐
│  Now Showing                                  [+ Add Film] [≡]  │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          │
│  │   [Image]    │  │   [Image]    │  │   [Image]    │          │
│  ├──────────────┤  ├──────────────┤  ├──────────────┤          │
│  │ Film Name    │  │ Film Name    │  │ Film Name    │          │
│  │ 📅 2024  ⭐  │  │ 📅 2024  ⭐  │  │ 📅 2024  ⭐  │          │
│  │              │  │              │  │              │          │
│  │ Description  │  │ Description  │  │ Description  │          │
│  │ Lorem ipsum  │  │ Lorem ipsum  │  │ Lorem ipsum  │          │
│  │ dolor sit..  │  │ dolor sit..  │  │ dolor sit..  │          │
│  │              │  │              │  │              │          │
│  │ 💰 Rp 50K   │  │ 💰 Rp 50K   │  │ 💰 Rp 50K   │          │
│  │              │  │              │  │              │          │
│  │ [Buy] [Edit] │  │ [Buy] [Edit] │  │ [Buy] [Edit] │          │
│  │      [Del]   │  │      [Del]   │  │      [Del]   │          │
│  └──────────────┘  └──────────────┘  └──────────────┘          │
│                                                                  │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          │
│  │   [Image]    │  │   [Image]    │  │   [Image]    │          │
│  │   ...        │  │   ...        │  │   ...        │          │
│  └──────────────┘  └──────────────┘  └──────────────┘          │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

**Karakteristik:**
- Layout: GridView (3 kolom)
- Card: Vertikal besar dengan preview deskripsi
- Buttons: 3 button full width dengan label lengkap
- Spacing: 24px
- FAB: Di AppBar actions

---

## Add Film Page - Mobile View
```
┌─────────────────────────────────┐
│     Add Film              [<]   │  ← AppBar
├─────────────────────────────────┤
│                                 │
│  ┌───────────────────────────┐  │
│  │         🎬                │  │
│  │  Add a New Film           │  │
│  └───────────────────────────┘  │
│                                 │
│  Film Information               │  ← Section title
│  ┌───────────────────────────┐  │
│  │ 🎬 Film Name      _______ │  │
│  └───────────────────────────┘  │
│  ┌───────────────────────────┐  │
│  │ 📅 Year           _______ │  │
│  └───────────────────────────┘  │
│                                 │
│  Price & Media                  │  ← Section title
│  ┌───────────────────────────┐  │
│  │ ⭐ Rating (0-10)  _______ │  │
│  └───────────────────────────┘  │
│  ┌───────────────────────────┐  │
│  │ 💰 Price (Rp)    _______ │  │
│  └───────────────────────────┘  │
│  ┌───────────────────────────┐  │
│  │ 🔗 Image URL      _______ │  │
│  └───────────────────────────┘  │
│                                 │
│  Description                    │  ← Section title
│  ┌───────────────────────────┐  │
│  │ 📝 Description            │  │
│  │    ___________________   │  │
│  │    ___________________   │  │
│  │    ___________________   │  │
│  └───────────────────────────┘  │
│                                 │
│  [💾 SAVE FILM]                │
│  [✕ CANCEL]                    │
│                                 │
└─────────────────────────────────┘
```

**Karakteristik:**
- Layout: Full width, SingleChildScrollView
- Form: Fields stacked vertikal (1 per baris)
- Sections: Jelas dengan title separator
- Buttons: Full width, stacked vertikal

---

## Add Film Page - Widescreen View
```
┌────────────────────────────────────────────────────────────────────────┐
│  Add Film                              Editing: The Matrix   [≡]      │
├────────────────────────────────────────────────────────────────────────┤
│                                                                         │
│                  ┌──────────────────────────────────┐                 │
│                  │          🎬                       │                 │
│                  │   Add a New Film                  │                 │
│                  │   Fill in all the details below   │                 │
│                  └──────────────────────────────────┘                 │
│                                                                         │
│                     Basic Information                                  │
│                  ┌──────────────────────────────────┐                 │
│                  │ 🎬 Film Name    │ 📅 Release Year │                 │
│                  │ _______________ │ ______________ │                 │
│                  └──────────────────────────────────┘                 │
│                                                                         │
│                     Pricing & Rating                                   │
│                  ┌──────────────────────────────────┐                 │
│                  │ ⭐ Rating    │ 💰 Price (Rp) │                 │
│                  │ ____________ │ _____________ │                 │
│                  └──────────────────────────────────┘                 │
│                                                                         │
│                        Media                                           │
│                  ┌──────────────────────────────────┐                 │
│                  │ 🔗 Image URL                      │                 │
│                  │ ________________________________ │                 │
│                  └──────────────────────────────────┘                 │
│                                                                         │
│                     Description                                        │
│                  ┌──────────────────────────────────┐                 │
│                  │ 📝 Film Description              │                 │
│                  │ ________________________________ │                 │
│                  │ ________________________________ │                 │
│                  │ ________________________________ │                 │
│                  │ ________________________________ │                 │
│                  │ ________________________________ │                 │
│                  └──────────────────────────────────┘                 │
│                                                                         │
│                  [💾 SAVE FILM] [✕ CANCEL]                          │
│                                                                         │
└────────────────────────────────────────────────────────────────────────┘
```

**Karakteristik:**
- Layout: Centered form (max-width 1000px)
- Form: Paired fields (2 kolom) dengan spacing besar
- Sections: Header section dengan icon dan subtitle
- Buttons: Horizontal row (Save hijau, Cancel outlined)
- Spacing: 32px padding

---

## Key Differences Summary

### Layout Algorithm
```dart
// Breakpoint Router
final width = MediaQuery.of(context).size.width;
final isMobile = width < 600;

if (isMobile) {
  return MobileWidget();  // ListView / Full width
} else {
  return WidescreenWidget(); // GridView / Centered max-width
}
```

### CSS Equivalent (Media Query)
```css
/* Mobile */
@media (max-width: 599px) {
  .layout { display: flex; flex-direction: column; }
  .card { width: 100%; }
  .grid { columns: 1; }
}

/* Widescreen */
@media (min-width: 600px) {
  .layout { max-width: 1000px; margin: auto; }
  .grid { columns: 3; }
  .padding { padding: 32px; }
}
```

---

## Color Scheme (Consistent Across Both)
- **Primary Action (Save/Buy)**: Green (#4CAF50)
- **Secondary Action (Edit)**: Blue (#2196F3)
- **Danger Action (Delete)**: Red (#F44336)
- **Background Light**: Grey (#F5F5F5) - widescreen
- **Background Light**: Grey (#F9F9F9) - mobile
- **Text Primary**: Grey (#212121)
- **Text Secondary**: Grey (#757575)

---

**Both versions maintain 100% style consistency while providing optimal UX for their respective screen sizes.**
