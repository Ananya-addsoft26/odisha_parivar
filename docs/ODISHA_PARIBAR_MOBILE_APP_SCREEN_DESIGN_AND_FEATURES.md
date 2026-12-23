# Odisha Paribar Mobile Application — Screen Inventory, Features & UI/UX Design Specification

**Prepared From:** Software Requirement Specification (SRS) — Odisha Paribar Mobile Application (v1.0)  
**Department:** Odia Language, Literature & Culture Department, Government of Odisha (Directorate of Odisha Paribar)  
**Target Platform:** Android & iOS (Flutter / Dart) synchronized with Central NestJS + PostgreSQL Backend  
**Reference Theme:** Official Odisha Paribar Portal Visual Identity (Heritage Crimson-to-Saffron Gradient & Warm Ivory Canvas)

---

## Table of Contents
1. [Visual Theme & Design System (Gradient & Heritage Tokens)](#1-visual-theme--design-system)
2. [Global Navigation & App Shell Architecture](#2-global-navigation--app-shell-architecture)
3. [Master Screen Inventory (All 56 Screens)](#3-master-screen-inventory)
4. [Module A: Onboarding, Authentication & Registration Screens (SCR-01 to SCR-07)](#4-module-a-onboarding-authentication--registration-screens)
5. [Module B: Mobile Portal & Citizen Services Screens (SCR-08 to SCR-21)](#5-module-b-mobile-portal--citizen-services-screens)
6. [Module C: Odia Global Professional Network — OGPN Screens (SCR-22 to SCR-37)](#6-module-c-odia-global-professional-network--ogpn-screens)
7. [Module D: Odia Connect Social Network — OCSN Screens (SCR-38 to SCR-53)](#7-module-d-odia-connect-social-network--ocsn-screens)
8. [Module E: AI-Powered Chatbot & Virtual Assistant Screens (SCR-54 to SCR-55)](#8-module-e-ai-powered-chatbot--virtual-assistant-screens)
9. [Module F: Community / Page Admin & Moderation Screen (SCR-56)](#9-module-f-community--page-admin--moderation-screen)
10. [Cross-Cutting States, Accessibility & Security Rules](#10-cross-cutting-states-accessibility--security-rules)

---

## 1. Visual Theme & Design System

The mobile theme is directly derived from the **Odisha Paribar Portal reference design** (cultural heritage framing, bilingual English + Odia header, warm ivory surfaces, deep maroon typography, and signature **Crimson-to-Saffron linear gradients**).

### 1.1 Signature Gradients (From Reference Image)

| Gradient Token | Direction | Color Stops (Hex) | Where Applied |
| :--- | :--- | :--- | :--- |
| **`primaryButtonGradient`** | Left → Right (`0° → 90°`) | `#B11E17` (Crimson) → `#DF4D14` (Terracotta) → `#EF7A14` (Saffron Orange) | Primary CTA buttons (`LOGIN →`, `Register Now`, `Submit`, `Apply`, `Connect`), active FABs, primary progress bars |
| **`rolePillGradient`** | Left → Right | `#8C1914` (Deep Crimson) → `#C65214` (Burnt Copper) | Active role selector pills (`Pravasi Odia` / `Organisation`), active tab pills, selected filter chips |
| **`headlineGradient`** | Left → Right | `#F58220` (Bright Saffron) → `#DC4E15` (Terracotta) → `#7D1510` (Deep Maroon) | Hero display text (`Odisha's`), dashboard impact counters, featured section headers |
| **`heritageHeaderGradient`** | Top-Left → Bottom-Right | `#420B08` (Dark Maroon) → `#5A120E` (Primary Maroon) → `#9E1B16` (Primary Crimson) | AppBar headers, dark profile/community banners, legal footer, splash header |

### 1.2 Color Palette Tokens

| Category | Token Name | Hex Code | Usage |
| :--- | :--- | :--- | :--- |
| **Brand / Heritage** | `primaryMaroon` | `#5A120E` | Primary app bar, brand icons, active headers |
| | `primaryMaroonDark` | `#420B08` | Deep footer bar, dark modal headers, splash depth |
| | `primaryCrimson` | `#9E1B16` | Links, active checkboxes, highlighted badges |
| | `saffronOrange` | `#E86512` | Focused input borders, interactive accents, notification dots |
| | `saffronBright` | `#F58220` | Dark-mode primary accent, secondary badges, ratings |
| | `saffronTerracotta` | `#DC5C2F` | Warm illustrations, mid-gradient stop |
| | `goldHighlight` / `filigreeGold` | `#D68938` / `#C98B4B` | Pattachitra corner flourishes, award badges, verification seals |
| **Light Surfaces** | `scaffoldBackground` | `#FDFBF7` | Main screen background (Warm Ivory) |
| | `creamSurface` | `#FAF3EA` | Secondary section backgrounds, soft card headers |
| | `cardSurface` | `#FFFFFF` | Content cards, login card, bottom sheets |
| | `softTintSurface` | `#FFF8F1` | Callout banners, testimonial CTA box, notice highlights |
| | `warmBorder` | `#E6C9AA` | `1dp` card borders, divider accents |
| | `inputBorder` | `#E5DDD5` | Default text field outlines (`10dp` radius) |
| **Dark Surfaces** | `darkScaffold` | `#1A0D0B` | Dark mode canvas |
| | `darkSurface` | `#261411` | Dark mode AppBar & input fills |
| | `darkCard` | `#311B17` | Dark mode elevated cards |
| | `darkBorder` | `#4D2D27` | Dark mode card & input borders |
| **Typography** | `textPrimary` | `#3E1410` | Headings and primary body copy (Warm Espresso Maroon) |
| | `textSecondary` | `#6B534B` | Subtitles, metadata, timestamps |
| | `textMuted` | `#9A8A83` | Placeholders, disabled labels |
| | `textOnDark` / `textOnDarkMuted` | `#FFFFFF` / `#EBD6CB` | Text on gradient buttons, maroon headers, and dark mode |
| **Semantic Status** | `success` / `successSurface` | `#1E8E54` / `#E6F6EE` | Approved registrations, "Open" status, verified badges |
| | `warning` / `warningSurface` | `#D97706` / `#FEF3C7` | Pending review, event reminders, moderation hold |
| | `error` / `errorSurface` | `#C62828` / `#FDECEC` | Emergency cyclone alerts, SOS, validation errors, rejected status |

### 1.3 Cultural Motifs, Shapes & Typography
- **Cultural Borders & Ornamentation:**
  - **Sambalpuri / Ikat Geometric Strip:** Thin woven diamond-pattern accent bar (`#5A120E`, `#9E1B16`, `#D68938`) placed beneath top app bars and above footers (matching the reference portal).
  - **Pattachitra Corner Filigree:** Subtle gold (`#C98B4B`) corner flourishes inside hero cards (Login card, Certificate/ID card, Cultural Hub cards).
  - **Konark Chakra Watermark:** Low-opacity (`4%–6%`) Konark Sun Wheel vector behind hero headers and splash screens.
- **Shape Language:**
  - Cards: `18dp` rounded corners with `1dp` `#E6C9AA` border (`elevation: 0`).
  - Primary CTA Buttons: `50dp` full pill radius (`height: 50dp`), bold white label + trailing `→` icon.
  - Input Fields: `10dp` rounded corners, leading icon in warm muted tone, focused `1.5dp` `#E86512` border.
  - Chips & Pills: `24dp` pill radius; selected state uses `rolePillGradient` or `#E86512` fill.
- **Typography & Bilingual Rules:**
  - **English Font:** Clean geometric sans-serif (Inter / Poppins) with bold headline weights (`700`) and readable body (`14sp–16sp`).
  - **Odia Script (`ଓଡ଼ିଆ`):** Noto Sans Oriya paired inline or stacked directly below English titles on primary screens (e.g., `Nearby Services / ସେବା`, `Events / ଅନୁଷ୍ଠାନ`, `Notifications / ସୂଚନା`).
  - **Accessibility:** Supports dynamic text scaling (`A-`, `A`, `A+`) synchronized with user settings.

---

## 2. Global Navigation & App Shell Architecture

```text
+-------------------------------------------------------+
| [Emblem] Odisha Paribar       [EN/ଓଡ଼ିଆ] [Search] [🔔] |  <- Maroon / Ivory AppBar + Ikat Strip
+-------------------------------------------------------+
|                                                       |
|               Active Screen Viewport                  |
|   (Public Portal / Dashboard / OGPN / OCSN / Hub)     |
|                                                       |
|                                          +---------+  |
|                                          |  🤖 AI  |  |  <- Floating Gradient AI Assistant Orb
|                                          +---------+  |
+-------------------------------------------------------+
|  [🏠 Home]   [💼 OGPN]   [🌐 OCSN]   [📍 Near]  [👤 Me] |  <- Bottom Navigation Bar (5 Tabs)
+-------------------------------------------------------+
```

### Navigation Structure by User State
1. **Public (Unauthenticated) Mode:**
   - Bottom Bar: `Home` (Public Portal) · `Events` · `Directory` · `Nearby` · `Sign In`
   - Top Bar includes quick `EN / ଓଡ଼ିଆ` switcher, `Search`, and `Login / Register` CTA.
2. **Authenticated (Registered User) Mode:**
   - **Tab 1 — Home (`Dashboard`):** Unified Odisha Paribar dashboard, registrations, grievances, news, gallery, CMS services.
   - **Tab 2 — OGPN (`Professional`):** Professional feed, network, jobs, mentorship, B2B directory, Connect with Odisha.
   - **Tab 3 — OCSN (`Social`):** Social feed, stories, reels, live streams, cultural hub, diaspora discovery, memories.
   - **Tab 4 — Nearby / Events (`Explore`):** GPS-enabled Nearby Services map/list + Community Events Hub + Directory.
   - **Tab 5 — Profile (`Me`):** Citizen ID/Registration status, OGPN/OCSN profile toggle, Privacy & Security, Settings, Logout.
   - **Persistent Floating Trigger:** Gradient **AI Chatbot Orb** (`#B11E17 → #EF7A14`) accessible from every tab for context-aware assistance.

---

## 3. Master Screen Inventory

| Screen ID | Screen Name | Module | SRS Ref | Access Mode | Primary Purpose |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **SCR-01** | Splash Screen | Core / Auth | 5.3, 5.11 | Public | Brand intro, Konark watermark, session/token & language init |
| **SCR-02** | Welcome & Language Selection | Core / Auth | 5.3, 5.7 | Public | Select `English` / `ଓଡ଼ିଆ`, choose Public Explore vs Login/Register |
| **SCR-03** | End User Login | Core / Auth | 4 (UC-AUTH-01) | Public | Role pill login (`Pravasi Odia/Org` vs `Dept`), credentials, captcha |
| **SCR-04** | Forgot Password & Account Recovery | Core / Auth | 4, 7.4 | Public | Recover account via Email/Mobile OTP and reset password |
| **SCR-05** | Registration Category Selection | Core / Auth | 1.4, 5.2, 7.4 | Public | Choose Pravasi Odia, Odia Association, Temple Trust, or Cultural Body |
| **SCR-06** | Registration Form & OTP Verification | Core / Auth | 1.4, 5.2, 7.4 | Public | Multi-step registration form, document upload, OTP/email verification |
| **SCR-07** | Registration Status Tracker | Core / Auth | 5.2, 5.6 | Registered | View approval workflow status, officer remarks, digital ID badge |
| **SCR-08** | Public Portal Home | Mobile Portal | 5.1, 5.3 | Public | Public CMS info, news, events, gallery, directory & FAQs without login |
| **SCR-09** | Registered User Dashboard | Mobile Portal | 5.1, 5.3, 5.11 | Registered | Personalized hub bridging Portal Services, OGPN, OCSN & AI Assistant |
| **SCR-10** | User Profile & Account Settings | Mobile Portal | 5.1, 5.8 | Registered | Manage account info, language, font scale, dark mode, password, logout |
| **SCR-11** | GPS-Enabled Nearby Services | Mobile Portal | 5.4 (Fig 5.2) | Public / Reg | Map & list of Police, Hospitals, Odisha Bhavans, Restaurants, Handloom |
| **SCR-12** | Events Hub & Calendar | Mobile Portal | 5.5 (Fig 5.3) | Public / Reg | Searchable events, week/full calendar strip, category filters |
| **SCR-13** | Event Details & Media Submission | Mobile Portal | 5.5 | Public / Reg | Event details, RSVP, upload event photos/videos (moderated workflow) |
| **SCR-14** | Community Voices (Testimonials) | Mobile Portal | 5.5 (Fig 5.4) | Public / Reg | Bilingual diaspora stories, stats banner, NRI/Resident filters |
| **SCR-15** | Submit Testimonial | Mobile Portal | 5.5 | Registered | Submit story/testimonial for departmental review & approval |
| **SCR-16** | Notifications & Alerts Center | Mobile Portal | 5.6 (Fig 5.5) | Registered | Categorized alerts (Emergency, Event, Scholarship, Registration), filters |
| **SCR-17** | Global Directory & World Map | Mobile Portal | 1.4, 5.1, 5.2 | Public / Reg | Search Odia Associations, Temple Trusts, Cultural Troupes on map/list |
| **SCR-18** | News, Announcements & Reader | Mobile Portal | 5.1, 5.2, 5.9 | Public / Reg | CMS-synced official announcements, circulars, and article reader |
| **SCR-19** | Photo & Video Gallery | Mobile Portal | 5.1, 5.2 | Public / Reg | Official & approved community photo albums and video player |
| **SCR-20** | Grievance Registration & Tracking | Mobile Portal | 1.3, 1.4, 8.9 | Registered | Submit grievance with attachments, track ticket lifecycle & CCE updates |
| **SCR-21** | FAQs & Contact Centre | Mobile Portal | 5.1, 5.2 | Public / Reg | Searchable FAQs, Directorate contacts, CCE helpline & support form |
| **SCR-22** | OGPN Professional Feed | OGPN | 6.5 (UC-OGPN-03) | Registered | Professional stream with category filters, polls, jobs & interactions |
| **SCR-23** | OGPN Create Professional Post | OGPN | 6.5 | Registered | Composer for text, media, documents, articles, polls & category tags |
| **SCR-24** | OGPN Professional Profile | OGPN | 6.3 (UC-OGPN-01) | Registered | Rich CV+, diaspora origin, "I Can Help With" & "I Am Looking For" |
| **SCR-25** | OGPN Edit Professional Profile | OGPN | 6.3 | Registered | Edit experience, education, skills, certifications, publications & matching tags |
| **SCR-26** | OGPN My Network & Connections | OGPN | 6.4 (UC-OGPN-02) | Registered | Connection requests, mutuals, followers, location/profession suggestions |
| **SCR-27** | OGPN Professional Messaging | OGPN | 6.6 (UC-OGPN-04) | Registered | 1-to-1 & group messaging, file sharing, communication privacy controls |
| **SCR-28** | OGPN Jobs & Opportunities Hub | OGPN | 6.7 (UC-OGPN-05) | Registered | Search/filter jobs, internships, freelance; apply & track applications |
| **SCR-29** | OGPN Business & B2B Network | OGPN | 6.8, 6.15 | Registered | Odia Business Directory, startup/investor discovery, B2B enquiries |
| **SCR-30** | OGPN Business Profile & Enquiry | OGPN | 6.8, 6.15 | Registered | Enterprise showcase, products/services, founder bio, partnership form |
| **SCR-31** | OGPN Skills & Experts Directory | OGPN | 6.9 (UC-OGPN-07) | Registered | Skill-tag search, expert listing, peer endorsements & recommendations |
| **SCR-32** | OGPN Mentorship Hub | OGPN | 6.10 (UC-OGPN-08) | Registered | Mentor/Mentee onboarding, mentor discovery, request & session status |
| **SCR-33** | OGPN Groups, Alumni & Education | OGPN | 6.11, 6.14 | Registered | Geo/Profession/Alumni/Interest communities, institution & scholarship info |
| **SCR-34** | OGPN Knowledge Sharing Hub | OGPN | 6.13 (UC-OGPN-11) | Registered | Publish & read articles, research papers, podcasts, learning resources |
| **SCR-35** | OGPN Diaspora Directory & Search | OGPN | 6.16, 6.20 | Registered | Multi-facet global search across people, businesses, jobs, skills, events |
| **SCR-36** | OGPN Connect with Odisha & Recognition | OGPN | 6.17, 6.18 | Registered | Contribute expertise/investment to Odisha + awards & recognition showcase |
| **SCR-37** | OGPN Privacy, Visibility & Reporting | OGPN | 6.21, 6.22 | Registered | Contact/profile visibility, blocked users, report content/profile modal |
| **SCR-38** | OCSN Social Feed & Stories Tray | OCSN | 7.7, 7.9 | Registered | Bilingual social stream, 24h stories bar, Odia reactions & inline translate |
| **SCR-39** | OCSN Create Post & Odia Composer | OCSN | 7.8, 7.20 | Registered | Multi-format social post with Odia stickers/expressions & visibility scope |
| **SCR-40** | OCSN Story Viewer & Creator | OCSN | 7.9 (OCSN-05) | Registered | Ephemeral stories + festival templates (Raja, Rath Yatra, Nuakhai) & polls |
| **SCR-41** | OCSN Short Videos / Reels | OCSN | 7.10 | Registered | Vertical reel feed + Reel creator with licensed Odia Audio Library |
| **SCR-42** | OCSN Live Streaming | OCSN | 7.11 (OCSN-06) | Reg / Org | Broadcast & watch cultural/community live sessions with chat & recording |
| **SCR-43** | OCSN Social Profile & Creator Studio | OCSN | 7.5, 7.21 | Registered | Social bio, origin badge, friends/followers, content tabs & creator analytics |
| **SCR-44** | OCSN Friends, Followers & Requests | OCSN | 7.6 (OCSN-03) | Registered | Friend requests, followers/following management, mutuals & suggestions |
| **SCR-45** | OCSN Social Messaging & Calls | OCSN | 7.12 (OCSN-07) | Registered | 1-to-1/group chat, Odia stickers, media sharing, voice/video call launch |
| **SCR-46** | OCSN Groups, Pages & Organizations | OCSN | 7.13, 7.14 | Registered | Geo/Origin/Interest groups & verified Cultural/Association Pages |
| **SCR-47** | OCSN Community Events Hub | OCSN | 7.15 (OCSN-08) | Registered | Diaspora cultural events, RSVP, reminders, post-event photo sharing |
| **SCR-48** | OCSN Odia Cultural Hub | OCSN | 7.18 | Public / Reg | Rich hub for Odissi/Chhau, Literature, Food, Festivals & Heritage |
| **SCR-49** | OCSN Diaspora Discovery ("Odia Around the World") | OCSN | 7.22 | Registered | Hierarchical `Country → City → Community` explorer |
| **SCR-50** | OCSN Memories & Digital Albums | OCSN | 7.23 (OCSN-09) | Registered | Flashback memories + Family/Community albums with privacy levels |
| **SCR-51** | OCSN Connect with Odisha Initiatives | OCSN | 7.24 (OCSN-10) | Registered | Volunteer, donate to approved causes, join heritage/social initiatives |
| **SCR-52** | OCSN Explore & Hashtag Search | OCSN | 7.16, 7.29 | Registered | Trending Odia hashtags, creator discovery, cross-entity social search |
| **SCR-53** | OCSN Privacy, Safety & Account Controls | OCSN | 7.25, 7.30 | Registered | Audience controls, block/mute/restrict, minor safety, account deletion |
| **SCR-54** | AI Chatbot Assistant Interface | AI Assistant | 8.3–8.14 | Public / Reg | Bilingual text chat, context-aware chips, deep-link cards, feedback, history |
| **SCR-55** | Voice-Enabled AI Assistant Overlay | AI Assistant | 8.10 | Public / Reg | English & Odia voice input (STT), spoken response (TTS), waveform UI |
| **SCR-56** | Community / Page Admin & Moderation Queue | Admin / Mod | 6.22, 7.26, 7.27 | Role-Based | Review reported content, approve group/page requests, record mod actions |

---

## 4. Module A: Onboarding, Authentication & Registration Screens

### SCR-01: Splash Screen
- **SRS Mapping:** Sec 5.3, 5.11 (`UC-MOB-01`)
- **Theme & Gradient:** Full-bleed `heritageHeaderGradient` (`#420B08 → #5A120E → #9E1B16`) or warm ivory `#FDFBF7` with subtle `5%` Konark Chakra watermark and Sambalpuri border strips top/bottom.
- **UI Elements & Layout:**
  - Centered Odisha State Emblem inside a subtle gold-ringed badge (`#C98B4B`).
  - Bilingual Title: **Odisha Paribar** / **ଓଡ଼ିଶା ପରିବାର** (`headlineGradient` or crisp white on dark maroon).
  - Subtitle: *Odia Language, Literature & Culture Department · Government of Odisha*.
  - Minimal saffron-orange loading indicator (`#F58220`).
- **Behavior:** Checks stored JWT session, verifies network connectivity, loads saved language (`en` / `or`), routes either to `SCR-09` (authenticated), `SCR-08` (returning public user), or `SCR-02` (first launch).

### SCR-02: Welcome & Language Selection Screen
- **SRS Mapping:** Sec 5.3, 5.7, 7.19
- **Theme & Gradient:** Warm ivory `#FDFBF7` canvas, Pattachitra corner flourishes on hero card, `primaryButtonGradient` CTA.
- **UI Elements:**
  - Language selector cards: **English**, **ଓଡ଼ିଆ (Odia)**, **Bilingual (English + ଓଡ଼ିଆ)**.
  - 3-slide visual carousel introducing the ecosystem: *Citizen & Diaspora Services*, *OGPN Professional Network*, and *OCSN Cultural & Social Connect*.
  - Primary Gradient Pill Button: `Sign In / Register →` (`primaryButtonGradient`).
  - Secondary Outlined Pill Button: `Explore Public Portal` (routes to `SCR-08` without login).

### SCR-03: End User Login Screen (Reference Hero Screen)
- **SRS Mapping:** Sec 4 (`UC-AUTH-01`), Fig 4.1 & Reference Login Portal Image
- **Theme & Gradient:** Matches the uploaded reference image directly: `#FDFBF7` warm ivory backdrop, Ikat border accent, centered `#FFFFFF` card (`18dp` radius, `#E6C9AA` border, Pattachitra gold corners), active role pill with `rolePillGradient`, and `LOGIN →` CTA with `primaryButtonGradient`.

```text
+-------------------------------------------------------+
| [Emblem]  ଓଡ଼ିଶା ପରିବାର · Odisha Paribar    [EN | ଓଡ଼ିଆ] |
| ~~~~~~~~~~~~~~~ Ikat Geometric Strip ~~~~~~~~~~~~~~~~ |
|  Preserving                                           |
|  Odisha's  (Saffron -> Maroon Gradient)               |
|  Language · Literature · Culture                      |
|                                                       |
|  +-------------------------------------------------+  |
|  | ✿              Welcome back                  ✿ |  |
|  |       Sign in to continue to Odisha Paribar     |  |
|  |                                                 |  |
|  | I AM SIGNING IN AS                              |  |
|  | [ (●) Pravasi Odia / Org ] [ Gov Dept / CMS ]   |  |
|  |   ^-- rolePillGradient                          |  |
|  |                                                 |  |
|  | Email / Mobile / Username                       |  |
|  | [ ✉  official@odishaparibar.gov.in           ]  |  |
|  |                                                 |  |
|  | Password                                        |  |
|  | [ 🔒 Enter password                       👁 ]  |  |
|  |                                                 |  |
|  | Security Verification (when enabled)            |  |
|  | [ N 3 S K 5 ] [↻]  [ Type the code           ]  |  |
|  |                                                 |  |
|  | [✓] Remember me               Forgot password?  |  |
|  |                                                 |  |
|  | [============== LOGIN -> ===================]   |  |
|  |   ^-- primaryButtonGradient (#B11E17->#EF7A14)  |  |
|  |                                                 |  |
|  | New to Odisha Paribar? Register now | Public -> |  |
|  +-------------------------------------------------+  |
+-------------------------------------------------------+
```

- **Features & Rules:**
  - Dual Role Pill Toggle (`Pravasi Odia or Organisation` vs `Government Department / CMS`).
  - Email / Mobile Number input + Password field with visibility eye icon.
  - Optional Security Captcha refresh & input (aligned with portal parity).
  - Validates credentials via NestJS Passport JWT API; maps role to appropriate dashboard (`SCR-09` or Dept view); displays inline `#C62828` error banner on invalid credentials.

### SCR-04: Forgot Password & Account Recovery Screen
- **SRS Mapping:** Sec 4 (`UC-AUTH-01`), Sec 7.4 (`OCSN-01`)
- **UI Elements:** Step 1: Registered Email or Mobile input → Step 2: 6-digit OTP verification box with resend timer → Step 3: New Password & Confirm Password with strength meter → Primary Gradient CTA `Reset Password`.

### SCR-05: Registration Category Selection Screen
- **SRS Mapping:** Sec 1.4, 5.2
- **UI Elements:** Interactive selectable cards (with `#E6C9AA` borders, active state highlighted with `#E86512` border & `#FFF8F1` fill):
  1. **Pravasi Odia (Individual):** NRIs / Odias residing outside Odisha or overseas.
  2. **Odia Association:** Registered cultural/diaspora societies & Samaj organizations.
  3. **Jagannath Temple Trust:** Temple trusts across India and abroad.
  4. **Cultural Troupe / Institution:** Performing groups, literature bodies.
- **Action:** `Continue to Registration →` (`primaryButtonGradient`).

### SCR-06: Registration Form & OTP Verification Screen
- **SRS Mapping:** Sec 1.4, 5.2, 7.4
- **UI Elements:** Stepper indicator (`1. Basic Info` → `2. Origin & Location` → `3. Documents` → `4. Verify OTP`).
  - Fields adapt by category (Name/Org Name, Email, Mobile, Country, City, Odisha District/Origin, Registration No./Trust Deed upload for Associations & Trusts).
  - Duplicate account check before OTP dispatch.
  - Final OTP/Email Verification modal and confirmation screen displaying **Application Reference ID** and notice that departmental verification is in progress.

### SCR-07: Registration Status Tracker Screen
- **SRS Mapping:** Sec 5.2, 5.6
- **UI Elements:** Vertical timeline (`Submitted` → `Department Verification` → `Approved / Action Required`), status pill (`#1E8E54` Approved / `#D97706` Pending / `#C62828` Rejected), officer remarks card, and downloadable/viewable **Digital Odisha Paribar Member Card** once approved.

---

## 5. Module B: Mobile Portal & Citizen Services Screens

### SCR-08: Public Portal Home Screen
- **SRS Mapping:** Sec 5.1, 5.2, 5.3
- **Access:** Public (No authentication required).
- **Theme & Gradient:** Warm Ivory `#FDFBF7` canvas, `heritageHeaderGradient` hero banner with cultural imagery, white service tiles with `18dp` radius.
- **UI Elements:**
  - Top bar: Emblem + Bilingual Name + `A- / A / A+` font toggle + `EN / ଓଡ଼ିଆ` toggle + `Login` pill.
  - Hero Highlight Carousel (CMS-managed banners).
  - **Quick Services Grid:** `Register`, `News & Updates`, `Events`, `Gallery`, `Nearby Services`, `Directory`, `FAQs`, `Contact Us`.
  - Preview strips: *Upcoming Cultural Events*, *Latest News*, *Community Voices*.
  - Sign-in prompt banner for OGPN & OCSN access + Floating AI Chatbot Orb.

### SCR-09: Registered User Dashboard Screen
- **SRS Mapping:** Sec 5.1, 5.3, 5.11
- **Theme & Gradient:** Top welcome card styled in `heritageHeaderGradient` (`#420B08 → #9E1B16`) with Pattachitra gold trim (`#C98B4B`) showing User Avatar, Name, Member Category Badge (`Verified Pravasi Odia`), and City/Country.
- **UI Elements:**
  - **Ecosystem Switcher Cards (Large Feature Tiles):**
    1. **OGPN (Professional Network)** — Gradient accent badge, quick stats (Unread messages, Job alerts, Connection requests).
    2. **OCSN (Social & Cultural Network)** — Stories preview bubble, Cultural Hub & Reels shortcut.
    3. **Connect with Odisha** — Direct link to mentorship/volunteering/initiatives.
  - **Citizen & Portal Services Grid:** `My Registration`, `Nearby GPS Services`, `Events & Media Upload`, `Grievances`, `Testimonials`, `Directory`, `News`, `Gallery`.
  - **Recent Notifications Strip** (latest 3 unread alerts from `SCR-16`).

### SCR-10: User Profile & Account Settings Screen
- **SRS Mapping:** Sec 5.1, 5.7, 5.8
- **UI Elements:** Profile header, editable permitted fields, `Registration Details` shortcut, **Language Selector** (`English` / `ଓଡ଼ିଆ` / `Bilingual`), **Theme Switcher** (Light Ivory / Dark Espresso), **Font Size** (`A- A A+`), Change Password, Biometric Unlock toggle, Audit Activity summary, `Logout` button.

### SCR-11: GPS-Enabled Nearby Services Screen (Ref: Fig 5.2)
- **SRS Mapping:** Sec 5.4, Fig 5.2
- **Theme & Gradient:** Clean map top-half with custom saffron/maroon map pins; sliding bottom discovery sheet on `#FDFBF7` with `#E86512` active category pill and `primaryButtonGradient` `Get Path` buttons.
- **UI Elements:**
  - Search bar (`Search services...`) + GPS re-center icon.
  - Featured nearest card (e.g., *Odisha Bhavan / Community Center* — `within 5 mins walk` + `Get Path` gradient button).
  - Horizontal Category Filter Pills: `All / ସବୁ`, `Police Stations`, `Hospitals / ସ୍ୱାସ୍ଥ୍ୟ`, `Odisha Bhavans`, `Odia Restaurants`, `Arts & Crafts`, `Handloom`, `Cultural Troupes`.
  - Result Cards: Photo thumbnail, Distance badge (`0.8 km`), Bilingual name, Star rating, Address, `Open / Hours` status (`#1E8E54`), Direct **Call** button, **Navigate** button.
  - **Privacy Notice Pill:** *"GPS coordinates are used solely in real time and are never stored or logged."*
  - **Community Notice Box** (`#FFF8F1` / soft blue-cream) + floating **SOS** emergency button (`#C62828`) for instant local Police/Hospital emergency dialing.

### SCR-12: Events Hub & Calendar Screen (Ref: Fig 5.3)
- **SRS Mapping:** Sec 5.5, Fig 5.3
- **UI Elements:**
  - Header `Events / ଅନୁଷ୍ଠାନ` + Search & Filter bar.
  - Horizontal 7-day date strip (active date highlighted in `#E86512` solid orange card) + `Full Calendar 📅` modal trigger.
  - Category chips: `All`, `Festivals`, `Arts`, `Workshops`, `Music`, `Diaspora`.
  - Rich Event Cards: Full-bleed banner photo, category badges (`Festival`, `Heritage`), bookmark heart icon, Bilingual Title (e.g., *Ratha Yatra Cultural Meet / ରଥଯାତ୍ରା ସାଂସ୍କୃତିକ ମିଳନ*), Date/Time, Location, Attendee stack (`+50`), Share button, and `View Details →` (`primaryButtonGradient` pill).
  - Bottom Banner: *"Organize Your Own?"* with `Create Event →` CTA (for authorized organizers).

### SCR-13: Event Details & Media Submission Screen
- **SRS Mapping:** Sec 5.5
- **UI Elements:** Hero image, full schedule, venue map link, RSVP/Register toggle, Event Updates tab, and **Submit Event Media** section (authenticated users only):
  - Camera capture or Gallery picker for Photos & Videos.
  - Caption & consent checkbox.
  - Submission tracker showing **Departmental Review Status** (`Submitted → Under Review → Published to Gallery`).

### SCR-14: Community Voices / Testimonials Screen (Ref: Fig 5.4)
- **SRS Mapping:** Sec 5.5, Fig 5.4
- **UI Elements:**
  - Bilingual Hero Title: *Connecting Hearts Across Borders*.
  - Two deep navy/maroon impact counter cards: `50K+ Total Stories` and `120+ Active Members`.
  - Segmented Filter Chips: `All (ସମସ୍ତ)`, `NRIs (ପ୍ରବାସୀ)`, `Resident (ବାସିନ୍ଦା)`.
  - Testimonial Cards (top `#E86512` accent bar): Avatar, Author Name & Global City (e.g., *Toronto, Canada*, *Dubai, UAE*, *Bhubaneswar, India*), like counter pill, Bilingual quote (English + Odia), topic tags, date.
  - Bottom CTA Card (`#FFF8F1`): *"Share Your Story"* with `Submit Testimonial >` (`primaryButtonGradient`).

### SCR-15: Submit Testimonial Screen
- **SRS Mapping:** Sec 5.5
- **UI Elements:** Role/Location auto-filled, Bilingual text fields (English / Odia), category tags (`NRI Services`, `Culture`, `Reunion`, `Support`), optional photo, notice: *"Testimonials are published after departmental approval"*, gradient `Submit` button.

### SCR-16: Notifications & Alerts Center Screen (Ref: Fig 5.5)
- **SRS Mapping:** Sec 5.6, Fig 5.5
- **UI Elements:**
  - Header `Notifications / ସୂଚନା` + Search icon.
  - Segmented Pill Toggle: `All` | `Unread ●` + Mark All Read & Delete/Clear icons.
  - Notification Cards with left color-coded vertical bar:
    - **Emergency / Cyclone Alert:** Red bar (`#C62828`), warning triangle icon.
    - **Event / Cultural:** Green/Orange bar (`#1E8E54` / `#E86512`), calendar icon.
    - **Registration / Scholarship / Status:** Saffron bar (`#F58220`), message icon.
    - **Community / Health:** Blue/Teal accent, home/info icon.
  - Bilingual headline, relative timestamp (`10 MINS AGO`), unread orange dot, chevron to deep-link into target screen, plus floating Filter FAB (`#E86512`).

### SCR-17: Global Directory & World Map Screen
- **SRS Mapping:** Sec 1.4, 5.1, 5.2
- **UI Elements:** Toggle between **World Map View** (clustered pins by country/city) and **List View**; filter by `Odia Associations`, `Jagannath Temple Trusts`, `Cultural Troupes`; detail bottom sheet with office-bearer contacts, address, website, and verification badge.

### SCR-18: News, Announcements & Article Reader Screen
- **SRS Mapping:** Sec 5.1, 5.2, 5.9
- **UI Elements:** Filterable list of CMS-published news, government circulars, and press releases; full-screen reader with bilingual toggle, PDF attachment download, and share sheet.

### SCR-19: Photo & Video Gallery Screen
- **SRS Mapping:** Sec 5.1, 5.2
- **UI Elements:** Tabs for `Photos` and `Videos`; album grid with event metadata; pinch-to-zoom lightbox viewer and inline video player; only shows department-approved media.

### SCR-20: Grievance Registration & Tracking Screen
- **SRS Mapping:** Sec 1.3, 1.4, 8.9
- **UI Elements:** Tab 1: **Lodge Grievance** (Category selector, Subject, Description, File/Photo attachment, Submit via `primaryButtonGradient`) · Tab 2: **My Grievances** (Ticket ID, Status pill: `Open / In Progress / Resolved`, CCE/Officer timeline remarks, Feedback rating).

### SCR-21: FAQs & Contact Centre Screen
- **SRS Mapping:** Sec 5.1, 5.2
- **UI Elements:** Expandable FAQ accordion grouped by category (Registration, Portal, OGPN, OCSN, Events), Directorate of Odisha Paribar office address, Toll-Free/CCE Helpline tap-to-call, official email, and quick shortcut to AI Chatbot (`SCR-54`).

---

## 6. Module C: Odia Global Professional Network — OGPN Screens

### SCR-22: OGPN Professional Feed Screen
- **SRS Mapping:** Sec 6.5 (`UC-OGPN-03`)
- **Theme & Gradient:** Warm ivory canvas; category pills with active `rolePillGradient`; post cards (`18dp`, `#E6C9AA` border); floating `+ Create Post` pill button (`primaryButtonGradient`).
- **UI Elements:**
  - Top Search bar (routes to `SCR-35`) + Messaging icon (`SCR-27`) + Notifications badge.
  - Horizontal Category Filter Strip: `All`, `Career`, `Business`, `Technology`, `Education`, `Research`, `Entrepreneurship`, `Odisha`, `Culture`, `Gov Opportunities`.
  - Feed Cards supporting Text, Images, Video, PDF Documents, Articles, Polls (interactive voting), Job Share Cards, and Event Cards.
  - Action Bar per post: `Like`, `Comment`, `Share`, `Repost`, `Save`, and overflow `Report` (`SCR-37`).

### SCR-23: OGPN Create Professional Post Screen
- **SRS Mapping:** Sec 6.5
- **UI Elements:** Author header + Visibility dropdown (`Public`, `Connections Only`, `Group`), Rich text editor, Attachment tray (Image, Video, Document/PDF, Poll builder), Mandatory Category tag selector, `Publish` (`primaryButtonGradient`).

### SCR-24: OGPN Professional Profile Screen (Own & Public View)
- **SRS Mapping:** Sec 6.3 (`UC-OGPN-01`)
- **UI Elements:**
  - `heritageHeaderGradient` cover banner with Pattachitra accents, circular avatar, Name, Designation & Organisation, Current City/Country & **Odisha Origin District**, Verification seal.
  - Primary Action Bar: `Connect` / `Follow` / `Message` (or `Edit Profile` on own view).
  - **"I Can Help With" Card** (Mint/Saffron chips: e.g., *Mentoring*, *Startup Support*, *Tech*, *Investment*).
  - **"I Am Looking For" Card** (Warm Cream chips: e.g., *Business Partners*, *Research Collaboration*, *Odisha Opportunities*).
  - Tabbed/Collapsible Sections: `About & Summary`, `Experience`, `Education`, `Skills & Endorsements`, `Certifications`, `Publications & Achievements`, `Diaspora Associations`, `Activity`.
  - Respects privacy settings (hides Email/Mobile if restricted).

### SCR-25: OGPN Edit Professional Profile Screen
- **SRS Mapping:** Sec 6.3
- **UI Elements:** Modular section forms for Personal/Diaspora Info, Employment History (Add/Edit/Delete), Education, Skills, Languages, Publications, Achievements, interactive multi-select chips for `"I Can Help With"` and `"I Am Looking For"`, plus quick privacy toggles.

### SCR-26: OGPN My Network & Connections Screen
- **SRS Mapping:** Sec 6.4 (`UC-OGPN-02`)
- **UI Elements:**
  - Pending Invitations card (`Accept` gradient pill / `Decline` outlined).
  - Tabs: `Connections`, `Followers`, `Following`, `Mutuals`.
  - **Smart Discovery Carousel:** *"Odia Professionals in Your City"*, *"From Your Odisha District"*, *"Similar Industry"*.

### SCR-27: OGPN Professional Messaging Screen
- **SRS Mapping:** Sec 6.6 (`UC-OGPN-04`)
- **UI Elements:**
  - Inbox view with search, filter (`All`, `Unread`, `Groups`), 1-to-1 & Group threads.
  - Chat thread view: message bubbles (outgoing in `#9E1B16`/`#5A120E`, incoming in `#FFFFFF` with `#E6C9AA` border), document/image attachment picker, message delivery indicators, header menu (`Mute`, `Block`, `Report`, `Communication Controls`).

### SCR-28: OGPN Jobs & Opportunities Hub Screen
- **SRS Mapping:** Sec 6.7 (`UC-OGPN-05`)
- **UI Elements:**
  - Tabs: `Explore Jobs`, `Saved`, `My Applications`.
  - Filter bar: `Full-time`, `Internship`, `Freelance`, `Odisha-based`, `Remote/Global`, Industry.
  - Job Cards: Company logo, Role title, Location, Compensation/Type pill, `Quick Apply` (`primaryButtonGradient`) or `Save`.
  - Job Detail Bottom Sheet & Application Status Tracker (`Applied → Shortlisted → Closed`).

### SCR-29: OGPN Business & B2B Entrepreneurship Network Screen
- **SRS Mapping:** Sec 6.8, 6.15 (`UC-OGPN-06`, `UC-OGPN-13`)
- **UI Elements:**
  - Sub-tabs: `Odia Business Directory`, `Startups & Founders`, `Investors`, `Business Events`.
  - Search & filters by industry, country/city, product/service type.
  - Business Cards with founder avatar, sector tag, offerings summary, `Enquire` & `Partnership Request` buttons.

### SCR-30: OGPN Business Profile & Enquiry Screen
- **SRS Mapping:** Sec 6.8, 6.15
- **UI Elements:** Business banner, Founder bio card, Products & Services catalog, B2B Referral count, `Send Business Enquiry` / `Request Partnership` modal form, and `Register/Edit My Business` form for business owners.

### SCR-31: OGPN Skills & Experts Directory Screen
- **SRS Mapping:** Sec 6.9 (`UC-OGPN-07`)
- **UI Elements:** Skill autocomplete search bar, trending skill tags (`AI/ML`, `Handloom Export`, `Biotech`, `FinTech`, `Public Policy`), Expert cards with years of experience, endorsement counters, `Endorse Skill` & `Recommend` actions.

### SCR-32: OGPN Mentorship Hub Screen
- **SRS Mapping:** Sec 6.10 (`UC-OGPN-08`)
- **UI Elements:**
  - Top Role Toggle Card: *"Become a Mentor"* / *"Find a Mentor"* (Mentee).
  - Mentor Profile Setup form (Expertise, Industry, Mentoring Areas, Weekly Availability, Preferred Mode: Video/Audio/Chat).
  - Mentor Cards + `Request Mentorship` modal (goal note + preferred slot).
  - **My Mentorships Tab:** Incoming requests (Accept/Decline for Mentors) & Sent request status tracker (for Mentees).

### SCR-33: OGPN Groups, Alumni & Education Network Screen
- **SRS Mapping:** Sec 6.11, 6.14 (`UC-OGPN-09`, `UC-OGPN-12`)
- **UI Elements:**
  - Category Tabs: `Geography` (e.g., *Odias in USA*, *UAE*, *Singapore*), `Profession` (*Doctors*, *IT*, *Engineers*, *Lawyers*), `Education & Alumni` (Universities/Colleges), `Interests` (*Startups*, *Literature*, *Research*).
  - **Education & Career Drawer:** Institution profiles, Alumni connect, Scholarship & Internship listings.
  - Community Detail view with member list, group feed, `Join / Request to Join / Leave` button.

### SCR-34: OGPN Knowledge Sharing Hub Screen
- **SRS Mapping:** Sec 6.13 (`UC-OGPN-11`)
- **UI Elements:**
  - Format Tabs: `Articles & Blogs`, `Research Papers`, `Webinars`, `Podcasts`, `Learning Resources`.
  - Reader view with citations, PDF download, author follow button, bookmark.
  - `+ Contribute Knowledge` form (Title, Type, Rich Content / File Upload, Category, Submit for review/publish).

### SCR-35: OGPN Diaspora Directory & Global Search Screen
- **SRS Mapping:** Sec 6.16, 6.20 (`UC-OGPN-14`, `UC-OGPN-18`)
- **UI Elements:** Unified search input + entity tabs (`All`, `People`, `Businesses`, `Jobs`, `Skills`, `Mentors`, `Communities`, `Events`, `Knowledge`) + Advanced Multi-Facet Filter Sheet (`Country`, `City`, `Odisha District`, `Profession`, `Industry`, `Experience`, `Language`, `Mentor Available`, `Volunteer Available`).

### SCR-36: OGPN Connect with Odisha & Recognition Screen
- **SRS Mapping:** Sec 6.17, 6.18 (`UC-OGPN-15`, `UC-OGPN-16`)
- **UI Elements:**
  - **Connect Back to Odisha Tab:** Select contribution areas (*Mentorship*, *Gov/Academic Initiatives*, *Startup Support*, *Investment*, *Research*, *Volunteering*, *Odia Culture*), specify availability & engagement mode, submit & track status.
  - **Recognition & Awards Tab:** Highlighted diaspora achievers, peer recommendations, and `Submit Achievement / Award / Certification` form (with verification attachment).

### SCR-37: OGPN Privacy, Visibility & Moderation Reporting Screen
- **SRS Mapping:** Sec 6.21, 6.22 (`UC-OGPN-19`, `UC-OGPN-21`)
- **UI Elements:**
  - Granular toggles: `Profile Visibility` (Public / Connections / Diaspora Only), `Show Email`, `Show Mobile`, `Who Can Message Me`, `Connection Request Rules`, `Blocked Users List`.
  - Reusable **Report Modal** triggered from any profile/post/message/business (select category, add details, submit to moderation queue).

---

## 7. Module D: Odia Connect Social Network — OCSN Screens

### SCR-38: OCSN Social Feed & Stories Tray Screen
- **SRS Mapping:** Sec 7.7, 7.9, 7.19, 7.20
- **Theme & Gradient:** Warm ivory canvas; Story rings styled with `primaryButtonGradient` (`#B11E17 → #EF7A14`) to indicate unseen stories; bilingual header with `English / ଓଡ଼ିଆ` toggle.
- **UI Elements:**
  - Top Bar: OCSN Logo + `+ Create` + Messaging (`SCR-45`) + Explore Search (`SCR-52`).
  - **Stories Tray:** Horizontal avatars starting with `Your Story (+)`, followed by friends, creators, and festival-framed stories.
  - **Feed Stream:** Mixed cards (Text, Photo Carousel, Video, Reel preview, Cultural Hub feature, Event invite, Live Stream banner).
  - **Inline Translation Pill:** `View in Odia / ଓଡ଼ିଆରେ ଦେଖନ୍ତୁ` or `View in English` on every post.
  - **Odia Digital Reactions:** Long-press reaction tray featuring cultural emojis/expressions (`ନମସ୍କାର 🙏`, `ଜୟ ଜଗନ୍ନାଥ`, `ବଢ଼ିଆ!`, `ଶୁଭେଚ୍ଛା!`, `ମଜା ଲାଗିଲା!`).

### SCR-39: OCSN Create Post & Odia Expression Composer Screen
- **SRS Mapping:** Sec 7.8, 7.20 (`OCSN-04`)
- **UI Elements:** Audience pill (`Public`, `Friends`, `Community`, `Private`, `Selected Users`), bilingual text input, media attachers (Photo, Video, Document, Link, Poll, Location Check-in), **Odia Stickers & Expressions Drawer** (Odissi, Sambalpuri, Pattachitra, Konark, Odisha Food, Festival greetings), `Share Post` (`primaryButtonGradient`).

### SCR-40: OCSN Story Viewer & Creator Screen
- **SRS Mapping:** Sec 7.9 (`OCSN-05`)
- **UI Elements:**
  - **Viewer:** Full-screen vertical media with top progress bars, interactive Polls & Question stickers, quick Odia emoji reply bar, Report/Mute menu.
  - **Creator:** Camera/gallery picker, **Festival Templates Carousel** (*Raja*, *Rath Yatra*, *Nuakhai*, *Kumar Purnima*, *Durga Puja*, *Diwali*, *Pana Sankranti*, *Odisha Day*), text, location, Odia sticker & audio overlay, visibility picker.

### SCR-41: OCSN Short Videos / Reels Screen
- **SRS Mapping:** Sec 7.10
- **UI Elements:**
  - **Vertical Swipe Feed:** Full-screen 9:16 player, category pill (`Odissi`, `Sambalpuri`, `Food`, `Odisha Tourism`, `Comedy`, `Diaspora Life`), right-side vertical actions (Heart, Comment, Share, Save, Report), bottom creator chip + audio track ticker.
  - **Reel Studio / Creator:** Trim/upload short video, browse **Odia Audio Library** (licensed Odia songs, folk music, traditional instruments, festival sounds, poetry recordings), select category & publish.

### SCR-42: OCSN Live Streaming Screen
- **SRS Mapping:** Sec 7.11 (`OCSN-06`)
- **UI Elements:**
  - **Pre-Live Setup (Authorized Users/Orgs):** Title, category (Cultural Programme, Literature Session, Temple/Festival Event, Webinar), privacy, enable recording toggle, `Go Live` (`primaryButtonGradient`).
  - **Live Room:** Video feed, live viewer counter badge (`LIVE` in `#C62828`), scrolling live comments, floating Odia sticker reactions, share button, host comment moderation/pin controls, and auto-save recording prompt on end.

### SCR-43: OCSN Social Profile & Creator Studio Screen
- **SRS Mapping:** Sec 7.5, 7.21 (`OCSN-02`)
- **UI Elements:** Cover photo + circular avatar, Name, Bio, Current City & Odisha Origin, Language badge, **Creator Badge** (if enabled), Stats (`Friends`, `Followers`, `Following`), Action buttons (`Add Friend` / `Follow` / `Message`).
  - Tabs: `Posts`, `Photos & Reels`, `Albums`, `Communities`, and `Creator Insights` (reach & engagement metrics for Creators).

### SCR-44: OCSN Friends, Followers & Requests Screen
- **SRS Mapping:** Sec 7.6 (`OCSN-03`)
- **UI Elements:** Tabs for `Requests`, `Friends`, `Followers`, `Following`, `Suggestions`; mutual friends indicator, `Confirm / Delete` buttons, `Follow / Unfollow` pills.

### SCR-45: OCSN Social Messaging & Voice/Video Calls Screen
- **SRS Mapping:** Sec 7.12 (`OCSN-07`)
- **UI Elements:** Conversation list (1-to-1 & Groups) with active indicators; Chat Thread supporting text, photos/videos, **Odia Sticker Packs**, audio notes, top-bar **Voice Call** & **Video Call** icons, and Block/Mute/Report safety actions.

### SCR-46: OCSN Groups, Pages & Organizations Screen
- **SRS Mapping:** Sec 7.13, 7.14
- **UI Elements:**
  - **Groups Tab:** Organized by Country (*USA, UK, Canada, UAE*), City (*London, Dubai, NY, Toronto*), Odisha Origin (*Cuttack, Puri, Sambalpur, Ganjam*), Interests (*Odia Food, Literature, Cinema, Parents Abroad*). Public/Private lock indicator.
  - **Pages Tab:** Verified Cultural Bodies, Samaj Associations, Businesses, Public Initiatives (`Follow` CTA + Page feed).

### SCR-47: OCSN Community Events Hub Screen
- **SRS Mapping:** Sec 7.15 (`OCSN-08`)
- **UI Elements:** Event discovery (Rath Yatra, Odia Samaj picnics, Odia New Year), `Create Event` wizard, RSVP (`Going` / `Interested`), automated event reminders, live event updates tab, and post-event shared Photo/Video album link.

### SCR-48: OCSN Odia Cultural Hub Screen
- **SRS Mapping:** Sec 7.18
- **Theme & Gradient:** Rich cultural showcase cards with gold filigree borders (`#C98B4B`) and `headlineGradient` section banners.
- **UI Elements:** 5 Dedicated Pillars with visual cards, stories & curated media:
  1. **Culture:** Odissi, Chhau, Folk traditions, Pattachitra, Handicrafts, Sambalpuri.
  2. **Literature:** Odia Authors, Poetry, Short Stories, Literary Discussions.
  3. **Food:** Dalma, Pakhala, Chhena Poda, Mahaprasad, Regional Cuisine.
  4. **Festivals:** Rath Yatra, Raja, Nuakhai, Kumar Purnima, Pana Sankranti.
  5. **Heritage:** Konark, Jagannath Culture, Buddhist Heritage, Historic Monuments.

### SCR-49: OCSN Diaspora Discovery ("Odia Around the World") Screen
- **SRS Mapping:** Sec 7.22
- **UI Elements:** Interactive drill-down hierarchy **`Country → City → Community`** (e.g., *USA → California → Odia Community*), member counts, quick `Join Community` or `Discover Local Odias` (respecting privacy settings).

### SCR-50: OCSN Memories & Digital Albums Screen
- **SRS Mapping:** Sec 7.23 (`OCSN-09`)
- **UI Elements:**
  - **Memories Feed:** *"On This Day"* throwback cards (Previous Rath Yatra, Odisha Trips, Festival Memories) with `Share to Feed/Story`.
  - **Digital Albums Grid:** Create/browse albums (e.g., *My Odisha Trip*, *Rath Yatra 2026*, *Raja Celebration – Dubai*) with explicit privacy pill (`Private`, `Friends`, `Community`, `Public`).

### SCR-51: OCSN Connect with Odisha Initiatives Screen
- **SRS Mapping:** Sec 7.24 (`OCSN-10`)
- **UI Elements:** Initiative cards across *Volunteering*, *Approved Donations*, *Cultural Programmes*, *Student Mentoring*, *Heritage & Social Projects*; detail view with eligibility info, `Participate / Express Interest` form, and status tracker.

### SCR-52: OCSN Explore & Hashtag Search Screen
- **SRS Mapping:** Sec 7.16, 7.29
- **UI Elements:** Unified search bar + trending Odia hashtags (`#RathaYatra`, `#OdiaCuisine`, `#PravasiOdia`), Spotlight Creators row, and filter tabs (`People`, `Groups`, `Pages`, `Posts`, `Reels`, `Events`, `Cultural`, `Albums`).

### SCR-53: OCSN Privacy, Safety & Account Controls Screen
- **SRS Mapping:** Sec 7.25, 7.30
- **UI Elements:** Profile visibility (`Public / Friends / Private`), default post & story audience, who can comment/message, Blocked/Muted/Restricted Users manager, Minor Safety protections, and `Deactivate / Delete Account` workflow.

---

## 8. Module E: AI-Powered Chatbot & Virtual Assistant Screens

### SCR-54: AI Chatbot Assistant Interface Screen
- **SRS Mapping:** Sec 8.3–8.14 (`UC-AI-01`)
- **Theme & Gradient:** Floating circular trigger orb in `primaryButtonGradient` with friendly Odia assistant icon; chat modal header in `heritageHeaderGradient` (`#420B08 → #9E1B16`) with bilingual language pill (`English | ଓଡ଼ିଆ`).

```text
+-------------------------------------------------------+
| [🤖] Odisha Paribar AI Assistant   [EN | ଓଡ଼ିଆ] [🗑] [✕] |  <- heritageHeaderGradient
+-------------------------------------------------------+
| Context: Viewing Nearby Services                      |  <- Context-Aware Banner
|                                                       |
|  +-------------------------------------------------+  |
|  | ନମସ୍କାର! How can I assist you today?            |  |  <- AI Bubble (#FFFFFF, #E6C9AA border)
|  | [👍 Helpful] [👎 Not Helpful] [⚑ Report]        |  |
|  +-------------------------------------------------+  |
|                                                       |
|  [Check Registration Status] [Nearby Odisha Bhavan]   |  <- Suggested Prompt Chips
|  [Upcoming Rath Yatra Events] [Lodge a Grievance]     |
|                                                       |
|         +------------------------------------------+  |
|         | Where is the nearest Odia Association?   |  |  <- User Bubble (#9E1B16 / Saffron tint)
|         +------------------------------------------+  |
|                                                       |
|  +-------------------------------------------------+  |
|  | Here are 3 registered associations near you...  |  |
|  | [ Open Global Directory -> ] (Deep-link Card)   |  |
|  +-------------------------------------------------+  |
|                                                       |
+-------------------------------------------------------+
| [ 🎤 Voice ]  [ Ask in English or ଓଡ଼ିଆ...     ] [➤]  |  <- Input Bar + Gradient Send
+-------------------------------------------------------+
```

- **Key Features:**
  - **Context-Aware Guidance:** Detects active module (Events, Directory, Nearby, Grievance, OGPN, OCSN) to surface tailored quick prompts.
  - **Personalized Auth Responses:** For logged-in users (within RBAC limits), answers profile, registration status, grievance status, and notification queries.
  - **Deep-Link Action Cards:** Direct navigation buttons to relevant app screens + human/grievance escalation button (`Escalate to Support / Grievance`).
  - **Feedback Loop:** `Helpful`, `Not Helpful`, `Report an Issue` on every bot response + Conversation History / Clear Chat.

### SCR-55: Voice-Enabled AI Assistant Overlay Screen
- **SRS Mapping:** Sec 8.10
- **Theme & Gradient:** Deep dark maroon backdrop (`#1A0D0B` / `#420B08`) with animated concentric pulsing rings in `primaryButtonGradient` (`#B11E17 → #EF7A14`).
- **UI Elements:** Language selector (`English Voice` / `ଓଡ଼ିଆ Voice`), live Speech-to-Text transcript display, spoken Text-to-Speech (TTS) audio playback toggle, pause/stop mic button, and `Switch to Text Chat` toggle.

---

## 9. Module F: Community / Page Admin & Moderation Screen

### SCR-56: Community / Page Admin & Moderation Queue Screen
- **SRS Mapping:** Sec 6.22 (`UC-OGPN-21`), Sec 6.24, Sec 7.26, Sec 7.27
- **Access:** Role-restricted (`Community Administrator`, `Page Administrator`, `Moderator`, `Authorised Administrator`).
- **UI Elements:**
  - **Moderation Queue Tab:** Filterable list of reported Posts, Comments, Profiles, Stories, Reels, Live Streams, Businesses, Groups, or Events; content preview card, reporter reason, audit history, and action buttons (`Review`, `Resolve`, `Reject Report`, `Restrict Content`, `Remove`, `Block User`, `Refer for Further Action`).
  - **Group & Page Management Tab:** Pending membership requests (`Approve / Decline`), Page info editor, role assignments, and engagement/moderation summary.

---

## 10. Cross-Cutting States, Accessibility & Security Rules

1. **Network & Offline Handling (Sec 5.11):** Every data-driven screen includes cached read-only fallback (via local storage) where permitted, plus a branded Warm Ivory empty/offline card with `Retry` gradient button when backend sync is unavailable.
2. **Role-Based Access Control (RBAC):** Public users attempting authenticated actions (Event media upload, Testimonial submission, OGPN/OCSN features, Grievance filing) are shown a clean contextual prompt linking directly to `SCR-03` (Login) or `SCR-05` (Register).
3. **GPS & Data Privacy (Sec 5.4, 6.27, 7.30):** Real-time GPS coordinates on `SCR-11` are ephemeral and never logged; OGPN/OCSN profiles enforce user-configured visibility (`Public`, `Connections/Friends`, `Community`, `Private`) across all search and directory endpoints.
4. **Moderation Parity (Sec 5.5):** Event media (`SCR-13`) and Testimonials (`SCR-15`) explicitly display their pending-review state until approved via the central departmental CMS workflow.
