# 🔄 FLOW DIAGRAM - Responsive Architecture

## Application Flow

```
┌─────────────────────────────────────────────────────────┐
│                   User Opens App                         │
│              (flutter run / hot reload)                  │
└────────────────────┬────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────┐
│         Navigator Routes to film_page.dart               │
│         (film_page.dart is breakpoint router)           │
└────────────────────┬────────────────────────────────────┘
                     │
                     ▼
        ┌────────────────────────────┐
        │ Check Screen Width         │
        │ MediaQuery.of(context)...  │
        └────────────┬───────────────┘
                     │
         ┌───────────┴────────────┐
         │                        │
    width < 600px         width >= 600px
         │                        │
         ▼                        ▼
    ┌──────────────┐         ┌────────────────┐
    │FilmPageMobile│         │FilmPageWidescreen
    └──────┬───────┘         └────────┬────────┘
           │                          │
           ▼                          ▼
    ┌──────────────┐         ┌────────────────┐
    │ ListView.    │         │ GridView       │
    │ Builder      │         │ (3 columns)    │
    └──────┬───────┘         └────────┬────────┘
           │                          │
           ├─ ItemCount: n            ├─ ItemCount: n
           ├─ ItemBuilder:            ├─ ItemBuilder:
           │  Loop films              │  Loop films
           │                          │
           ▼                          ▼
    ┌──────────────────┐   ┌──────────────────┐
    │FilmCardMobile    │   │FilmCardWidescreen
    │(Compact)         │   │(Large + Preview) 
    └──────┬───────────┘   └─────────┬────────┘
           │                         │
           ├─ Image                  ├─ Image
           ├─ Title, Year, Rating    ├─ Title, Year, Rating
           ├─ Price                  ├─ Description preview
           └─ [Buy][Edit][Delete]    ├─ Price
                                     └─ [Buy][Edit][Delete]

           │◄────────── Callbacks: onBuy, onEdit, onDelete ──────►│
           │
           ├─► onEdit() ──► Get.toNamed(addfilm, arguments: film)
           ├─► onDelete() ─► filmController.deleteFilm(film.id)
           └─► onBuy() ───► paymentController.buyTicket(...)
```

---

## Add Film Page Flow

```
┌─────────────────────────────────────────────────────────┐
│    User Clicks Add/Edit Film Button                      │
│    Get.toNamed(AppRoutes.addfilm, arguments: film?)      │
└────────────────────┬────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────┐
│         Navigator Routes to addfilm_page.dart            │
│         (addfilm_page.dart is breakpoint router)        │
└────────────────────┬────────────────────────────────────┘
                     │
                     ▼
        ┌────────────────────────────┐
        │ Check Screen Width         │
        │ MediaQuery.of(context)...  │
        └────────────┬───────────────┘
                     │
         ┌───────────┴────────────┐
         │                        │
    width < 600px         width >= 600px
         │                        │
         ▼                        ▼
┌───────────────────┐  ┌──────────────────────┐
│AddFilmPageMobile  │  │AddFilmPageWidescreen │
└──────────┬────────┘  └──────────┬───────────┘
           │                      │
    SingleChildScroll      SingleChildScroll
    Padding(20)           Padding(32)
           │                      │
           ▼                      ▼
    ┌──────────────┐      ┌─────────────────┐
    │Form Fields   │      │Header Section   │
    │(1 per row)   │      │  + Icon         │
    └────┬─────────┘      │  + Title        │
         │                │  + Subtitle     │
         ├─ Film Name     └────────┬────────┘
         ├─ Year                   │
         ├─ Rating                 ▼
         ├─ Price          ┌─────────────────┐
         ├─ Image URL      │Form Section 1   │
         ├─ Description    │  (2 columns)    │
         │                 │Name | Year      │
         └─ [Save] [Cancel]└────────┬────────┘
                                   │
                                   ▼
                            ┌─────────────────┐
                            │Form Section 2   │
                            │  (2 columns)    │
                            │Rating | Price   │
                            └────────┬────────┘
                                     │
                                     ▼
                            ┌─────────────────┐
                            │Form Section 3   │
                            │  (1 column)     │
                            │Image URL        │
                            └────────┬────────┘
                                     │
                                     ▼
                            ┌─────────────────┐
                            │Form Section 4   │
                            │  (1 column)     │
                            │Description      │
                            └────────┬────────┘
                                     │
                                     ▼
                            ┌─────────────────┐
                            │Actions Row      │
                            │[Save] [Cancel]  │
                            └─────────────────┘
```

### Form Fields (Both Mobile & Widescreen)

```
┌────────────────────────────────────┐
│    ReusableTextField Widget        │
│    (Same styling, different layout)│
└────┬──────────────────────────────┘
     │
     ├─ TextField
     │  ├─ Controller: textEditingController
     │  ├─ Decoration:
     │  │  ├─ Label: "Field Name"
     │  │  ├─ Icon: Icons.iconName
     │  │  ├─ Hint: optional
     │  │  ├─ Filled: true
     │  │  ├─ FillColor: Colors.blue.shade50
     │  │  ├─ Border: OutlineInputBorder
     │  │  └─ FocusedBorder: Blue highlight
     │  │
     │  └─ Keyboard: type-specific
     │
     └─ Usage:
        ReusableTextField(
          controller: controller.nameC,
          label: "Film Name",
          icon: Icons.movie,
          isRequired: true,
        )
```

---

## Widget Reusability Map

```
┌──────────────────────────────────────────────────┐
│          Reusable Components                     │
│                                                  │
│  1. FilmCardMobile ─────┐                        │
│                         ├─► Used in:             │
│  2. FilmCardWidescreen ─┤   FilmPageMobile      │
│                         │   FilmPageWidescreen  │
│                         │                        │
│  3. ReusableTextField ──┼─► Used in:             │
│                         │   AddFilmPageMobile   │
│                         │   AddFilmPageWidescreen
│                         │                        │
└──────────────────────────────────────────────────┘

Benefits:
✅ DRY (Don't Repeat Yourself)
✅ Consistent Styling
✅ Easy to Maintain
✅ Easy to Update
✅ Single Source of Truth
```

---

## State Management Flow

```
┌─────────────────────────────────────┐
│    FilmController (GetX)             │
│    - films (Rx<List<FilmModel>>)     │
│    - deleteFilm()                    │
│    - addFilm()                       │
│    - updateFilm()                    │
└──────────┬──────────────────────────┘
           │
           ▼
┌─────────────────────────────────────┐
│    AddFilmController (GetX)          │
│    - film (Rx<FilmModel?>)           │
│    - nameC, yearC, ratingC, etc.    │
│    - submit()                        │
└──────────┬──────────────────────────┘
           │
           ▼
┌─────────────────────────────────────┐
│    PaymentController (GetX)          │
│    - buyTicket(name, price)          │
└──────────┬──────────────────────────┘
           │
           ▼
   ┌───────┴────────────┐
   │                    │
   ▼                    ▼
FilmPageMobile    FilmPageWidescreen
(Obx reactive)    (Obx reactive)
   │                    │
   └────────┬───────────┘
            │
            ▼
   Automatic re-render
   when controller state
   changes
```

---

## Breakpoint Decision Tree

```
START
  │
  ├─ Get screen width from MediaQuery
  │
  ├─ Compare: width < 600?
  │
  ├─── YES (Mobile)
  │     │
  │     ├─ Use FilmPageMobile OR AddFilmPageMobile
  │     ├─ Use FilmCardMobile
  │     ├─ ListViews, full-width layout
  │     └─ Compact spacing, smaller text
  │
  └─── NO (Widescreen)
        │
        ├─ Use FilmPageWidescreen OR AddFilmPageWidescreen
        ├─ Use FilmCardWidescreen
        ├─ GridViews, centered max-width
        └─ Spacious padding, larger text
```

---

## File Dependency Graph

```
film_page.dart
├─ imports FilmPageMobile
│  └─ imports FilmCardMobile
│     └─ imports FilmModel
└─ imports FilmPageWidescreen
   └─ imports FilmCardWidescreen
      └─ imports FilmModel

addfilm_page.dart
├─ imports AddFilmPageMobile
│  └─ imports ReusableTextField
└─ imports AddFilmPageWidescreen
   └─ imports ReusableTextField

Controllers (unchanged):
├─ FilmController
├─ AddFilmController
└─ PaymentController
```

---

## Responsive Behavior Timeline

```
Screen Width Evolution:
300px ────► 500px ────► 599px ────► 600px ────► 800px ────► 1200px

         Mobile View                Widescreen View
    ▲─────────────────────┬────────────────────────────────▲
    │                     │                                 │
    └─ ListView           │ GridView 3 columns              │
       1 column           │ (auto-layout change)            │
       Full width         │                                 │
       Compact            │ Centered max-width 1000px       │
       12px padding       │ 32px padding                    │
                          ▼
                    ⚡ TRANSITION POINT 600px
                    (Automatic re-layout)
```

---

## Data Flow Example: Delete Film

```
User clicks [Delete] button
    │
    ▼
FilmCardMobile/Widescreen
    │
    └─► onDelete() callback triggered
            │
            ▼
        filmController.deleteFilm(id)
            │
            ▼
        Update films RxList
            │
            ▼
        Obx detects change
            │
            ▼
        FilmPageMobile/Widescreen rebuilds
            │
            ▼
        ListView/GridView refreshes
            │
            ▼
        Card removed from UI
```

---

## Navigation Flow: Edit Film

```
FilmCard [Edit Button]
    │
    ▼
onEdit() callback
    │
    └─► Get.toNamed(
          AppRoutes.addfilm,
          arguments: filmModel
        )
    │
    ▼
addfilm_page.dart Breakpoint Router
    │
    ├─ Check width < 600?
    │
    ├─ YES ─► AddFilmPageMobile
    │         │
    │         └─ controller.film = arguments
    │            (prepopulate form)
    │
    └─ NO ──► AddFilmPageWidescreen
             │
             └─ controller.film = arguments
                (prepopulate form)
    │
    ▼
User edits fields & clicks Save
    │
    ▼
controller.submit()
    │
    └─► updateFilm(id, newData)
    │
    ▼
Get.back() ─► Return to FilmPage
    │
    ▼
FilmPage rebuilds with updated data
```

---

**Architecture Summary**: Clean separation between mobile & widescreen with reusable components and smart breakpoint routing ✅
