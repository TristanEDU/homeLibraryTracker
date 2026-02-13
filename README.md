# 📚 Personal Home Library Tracker

## Overview

This project is a **personal, self-hosted web application** for tracking all of the books in a household.

The goal is to create a **shared family library catalog** with **individual reading metrics**, built entirely with **vanilla HTML, CSS, and JavaScript**, using **Supabase** as the backend for authentication and data storage.

This is **not** a tutorial repo and **not** a finished product.  
It is a **learning-driven, intentionally staged build** designed to be implemented step by step using the **Phase Checklist**.

If you understand basic HTML, CSS, and JavaScript, you should be able to build this project fully on your own by following the phases in order.

---

## What This App Does

At a high level, the app allows a household to:

- Maintain a catalog of all physical books in the house
- Store detailed metadata for each book
- Organize books by:
  - author
  - series
  - subject/tags
  - classification (Dewey, LOC, or custom)
- Track **reading history per person**
- Generate **personal reading metrics** for each family member

All users belong to the same household, but **each user has their own reading metrics**.

---

## Core Design Principles

### 1. Vanilla JavaScript First
- No frameworks (React, Vue, etc.)
- No build step
- Plain HTML pages with ES module scripts
- Clear separation of concerns

### 2. Event-Based Metrics
- We do **not** store “times read” as a number
- Each completed read is logged as an event
- Metrics are calculated from reading history
- This keeps the system flexible and future-proof

### 3. Shared Data, Scoped Access
- The book library is shared across the household
- Reading logs are private to each user
- Security is enforced using Supabase Row Level Security (RLS)

### 4. Phased Construction
- The app is built in **clearly defined phases**
- Each phase introduces a small, manageable set of responsibilities
- No phase assumes the next phase is complete

---

## Technical Stack

### Frontend
- HTML
- CSS
- Vanilla JavaScript (ES Modules)

### Backend Services
- Supabase
  - PostgreSQL database
  - Authentication (email/password)
  - Row Level Security

### Hosting
- Frontend: static hosting (Netlify, Vercel, GitHub Pages, etc.)
- Backend: Supabase-hosted

---

## High-Level Architecture

```

Browser (HTML/CSS/JS)
|
|  Supabase JS Client
v
Supabase API
|
v
PostgreSQL Database

```

There is **no custom backend server**.  
All data access happens directly from the frontend through Supabase, protected by RLS policies.

---

## Key Concepts in the App

### Household
- Represents a single physical household
- All books belong to a household
- All users are linked to one household

### Users (Family Members)
- Each user logs in with their own account
- Each user has:
  - a display name
  - a household association
  - private reading logs

### Books
Each book can store:
- title
- subtitle
- publisher
- copyright year
- ISBN
- language
- description
- classification

Books can have:
- multiple authors
- optional series membership
- multiple tags/subjects

### Reading Logs
- One row per completed read
- Tied to:
  - a user
  - a book
  - a timestamp
- Used to calculate all metrics

---

## How the Phases Fit Together

The **Phase Checklist** is the authoritative build plan for this project.

This README explains **what** the system is and **why** it is designed this way.  
The phases explain **how** to build it incrementally.

### Phase Philosophy
- Phase 0–2: Infrastructure and authentication
- Phase 3–5: Core library functionality
- Phase 6–7: Metrics and insights
- Phase 8+: Quality and optional features

You should **never skip a phase**.  
If something feels confusing later, it usually means an earlier phase was rushed or incomplete.

---

## What This Project Is NOT

- Not a production SaaS
- Not optimized for massive scale
- Not a framework demo
- Not dependent on React or Next.js

This is a **personal system**, built to:
- learn full-stack fundamentals
- stay understandable long-term
- be owned entirely by the builder

---

## How to Use This Repository

1. Read this README fully
2. Review the **Goal Checklist**
3. Start at **Phase 0**
4. Only move forward when a phase feels solid
5. Treat each function and table as a learning unit

If you ever feel overwhelmed:
- Stop
- Go back one phase
- Verify assumptions

---

## Future Extensions (Out of Scope for MVP)

These are intentionally excluded from early phases:
- ISBN auto-lookup
- Cover images
- Barcode scanning
- CSV import/export
- Charts and graphs
- Mobile UI polish

The architecture supports these later — but they should not distract from the core build.

---

## Final Note

This project is designed to be:
- understandable
- maintainable
- extensible
- educational

If you can build this app end-to-end, you will have:
- a real multi-user system
- a real relational database
- real auth and security
- real metrics derived from events

That is **serious full-stack skill**, even without a framework.

Build slowly. Build cleanly. Trust the phases.
