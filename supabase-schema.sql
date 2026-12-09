-- Suggested Supabase schema for Deeni Pathshala BD
-- Apply only after creating a project. Review RLS policies before launch.

create table if not exists public.courses (
 id uuid primary key default gen_random_uuid(),
 title text not null,
 description text,
 monthly_usd numeric(10,2),
 monthly_bdt numeric(10,2),
 active boolean not null default true,
 sort_order int not null default 0,
 created_at timestamptz not null default now()
);

create table if not exists public.teachers (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 qualifications text,
 experience text,
 courses text[],
 photo_url text,
 active boolean not null default true,
 created_at timestamptz not null default now()
);

create table if not exists public.reviews (
 id uuid primary key default gen_random_uuid(),
 reviewer_name text not null,
 reviewer_role text,
 rating int check (rating between 1 and 5),
 review_text text not null,
 approved boolean not null default false,
 created_at timestamptz not null default now()
);

create table if not exists public.videos (
 id uuid primary key default gen_random_uuid(),
 title text not null,
 platform text not null check (platform in ('youtube','facebook')),
 video_url text not null,
 category text,
 published boolean not null default true,
 created_at timestamptz not null default now()
);

create table if not exists public.pdf_resources (
 id uuid primary key default gen_random_uuid(),
 title text not null,
 description text,
 category text,
 storage_path text not null,
 is_public boolean not null default true,
 created_at timestamptz not null default now()
);

create table if not exists public.trial_applications (
 id uuid primary key default gen_random_uuid(),
 student_name text not null,
 guardian_name text,
 student_category text,
 course text,
 preferred_teacher text,
 country text,
 whatsapp text not null,
 preferred_time text,
 message text,
 status text not null default 'new',
 created_at timestamptz not null default now()
);

-- Create a Supabase Storage bucket named: pdf-resources
-- Set bucket privacy according to whether PDFs are public or restricted.
-- Enable RLS on all tables and define admin-only write policies before launch.
