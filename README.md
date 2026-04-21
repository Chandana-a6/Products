# ProductOS — Product Management System

A clean, full-stack product management dashboard built with **Next.js 14**, **Tailwind CSS**, and **Supabase**.

---

## ✨ Features

- 📦 View all products in a sortable table
- ➕ Add new products via a modal form
- ✏️ Edit existing products inline
- 🗑️ Delete products with confirmation
- 🔍 Real-time search by name or assignee
- 📊 Stats: total products, total units, unique assignees
- 📱 Fully responsive — works on mobile and desktop

---

## 🗂️ Project Structure

```
product-management-system/
├── app/
│   ├── globals.css        # Global styles & CSS variables
│   ├── layout.tsx         # Root layout
│   └── page.tsx           # Main dashboard page
├── components/
│   ├── ProductForm.tsx    # Add / Edit modal form
│   ├── ProductTable.tsx   # Data table with edit & delete
│   ├── SearchBar.tsx      # Search input
│   └── StatsCard.tsx      # Metric cards
├── lib/
│   └── supabase.ts        # Supabase client + Product type
├── supabase-setup.sql     # SQL to run in Supabase
├── .env.local.example     # Environment variables template
└── README.md
```

---

## 🚀 Deployment Guide (Vercel + GitHub)

### Step 1 — Set up Supabase

1. Go to [supabase.com](https://supabase.com) and create a **free account**.
2. Click **"New Project"** and fill in a name, database password, and region.
3. Once the project is ready, go to **SQL Editor** (left sidebar).
4. Paste the contents of `supabase-setup.sql` and click **Run**.
5. Go to **Project Settings → API** and copy:
   - **Project URL** → `NEXT_PUBLIC_SUPABASE_URL`
   - **anon / public key** → `NEXT_PUBLIC_SUPABASE_ANON_KEY`

---

### Step 2 — Push to GitHub

1. Create a new repository on [github.com](https://github.com).
2. In your project folder, run:

```bash
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git push -u origin main
```

---

### Step 3 — Deploy on Vercel

1. Go to [vercel.com](https://vercel.com) and sign in with GitHub.
2. Click **"Add New Project"** → import your GitHub repository.
3. In the **Environment Variables** section, add:

| Name | Value |
|------|-------|
| `NEXT_PUBLIC_SUPABASE_URL` | Your Supabase project URL |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | Your Supabase anon key |

4. Click **Deploy**. Vercel will build and publish your app.
5. You'll get a live URL like `https://your-app.vercel.app` 🎉

---

### Step 4 — (Optional) Local Development

```bash
# 1. Clone the repo
git clone https://github.com/YOUR_USERNAME/YOUR_REPO.git
cd YOUR_REPO

# 2. Install dependencies
npm install

# 3. Set up environment variables
cp .env.local.example .env.local
# Edit .env.local with your Supabase credentials

# 4. Run the dev server
npm run dev
# Open http://localhost:3000
```

---

## 🔐 Environment Variables

| Variable | Description |
|----------|-------------|
| `NEXT_PUBLIC_SUPABASE_URL` | Your Supabase project URL |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | Your Supabase anon (public) API key |

Both variables are prefixed with `NEXT_PUBLIC_` so they're available in the browser.

---

## 🗄️ Database Schema

```sql
Table: products
├── id          UUID        PRIMARY KEY (auto-generated)
├── name        TEXT        NOT NULL
├── count       INTEGER     NOT NULL DEFAULT 0
├── assigned_to TEXT        NOT NULL
└── created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
```

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Next.js 14 (App Router) |
| Styling | Tailwind CSS |
| Database | Supabase (PostgreSQL) |
| Hosting | Vercel |
| Language | TypeScript |
