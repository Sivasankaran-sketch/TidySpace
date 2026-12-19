# TidySpace — Urban Issue Resolution System

**Name:** Bachu Sudharshan Reddy
**Student ID:** 231191101020
**University:** Dr.M.G.R. Educational and Research Institute (Deemed to be University)
**Subject:** Architecture & Management of Large Datasets — Assignment 3 (Data Analytics)

## About
TidySpace is a web app where citizens report urban problems (potholes, streetlights, garbage,
water leakage, drainage, electrical hazards, traffic signals). Each report gets a ticket ID and a
60-minute resolution deadline (SLA) with a live countdown gauge. Authorities mark tickets resolved
by uploading a proof photo.

## Features
- 4-step report wizard (details → email OTP verification → problem details + photo → review)
- Email OTP verification using EmailJS
- Ticket tracking by ID with live status refresh
- Authority console (PIN protected) with Pending / Overdue / Resolved filters
- Before and after photo proof on resolved tickets

## Tech stack
HTML, CSS, JavaScript (single file), EmailJS, browser localStorage

## Data / database
Tickets are stored in the browser's `localStorage` (key prefix `civicgrid_tickets:`).
See `database/schema.sql` for the equivalent relational schema and
`database/sample-ticket.json` for the record structure.

## How to run
Open `index.html` in any modern browser. No installation needed.

## Live demo
Enable GitHub Pages (Settings → Pages → main branch) to host it online.

## Limitations
- Data is stored per browser/device only (no shared server database).
- The authority PIN is in client-side code, so this is a demo, not production security.
