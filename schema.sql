-- Supabase / PostgreSQL. Executar no SQL Editor do projeto.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key default gen_random_uuid(),
  twitch_user_id text unique not null,
  twitch_login text not null,
  display_name text not null,
  avatar_url text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.wallets (
  user_id uuid primary key references public.profiles(id) on delete cascade,
  balance bigint not null default 0 check (balance >= 0),
  updated_at timestamptz not null default now()
);

-- Ledger imutável: cada crédito/débito tem uma origem única para evitar duplicados.
create table if not exists public.credit_transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  amount bigint not null check (amount <> 0),
  reason text not null,
  source_event_id text unique,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create table if not exists public.rewards (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  description text not null default '',
  category text not null,
  price bigint not null check (price > 0),
  stock integer check (stock is null or stock >= 0),
  image_url text,
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.redemptions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id),
  reward_id uuid not null references public.rewards(id),
  price_paid bigint not null check (price_paid > 0),
  status text not null default 'pending' check (status in ('pending','approved','processing','shipped','completed','rejected','cancelled')),
  delivery_notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists credit_transactions_user_created_idx on public.credit_transactions(user_id, created_at desc);
create index if not exists redemptions_user_created_idx on public.redemptions(user_id, created_at desc);

-- Segurança: bloquear acesso público direto; operações de saldo/resgate devem passar pelo backend.
alter table public.profiles enable row level security;
alter table public.wallets enable row level security;
alter table public.credit_transactions enable row level security;
alter table public.rewards enable row level security;
alter table public.redemptions enable row level security;

-- Sem políticas permissivas: o backend usa service role apenas no servidor.
-- Nunca expor SUPABASE_SERVICE_ROLE_KEY no frontend.
