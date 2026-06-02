-- Criar tabela de perfis de usuários em public
create table public.users (
  id uuid references auth.users on delete cascade primary key,
  name text not null,
  email text not null unique,
  role text default 'user' check (role in ('admin', 'user', 'manager')),
  phone text,
  cpf text,
  nationality text default 'Não informado',
  country_of_operation text default 'Não informado',
  education_level text default 'Não informado',
  active boolean default true,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null,
  updated_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Habilitar Row Level Security (RLS)
alter table public.users enable row level security;

-- Criar políticas de acesso
create policy "Qualquer pessoa autenticada pode ler usuários"
  on public.users for select
  to authenticated
  using (true);

create policy "Usuários podem atualizar seus próprios perfis"
  on public.users for update
  to authenticated
  using (auth.uid() = id);

create policy "Admins têm controle total sobre usuários"
  on public.users for all
  to authenticated
  using (
    exists (
      select 1 from public.users
      where id = auth.uid() and role = 'admin'
    )
  );

-- Tabela de Laudos (laudus)
create table public.laudus (
  id uuid default gen_random_uuid() primary key,
  images text[] default '{}',
  title text not null,
  specialty text,
  content text,
  conclusion text,
  free boolean default false,
  status text default 'pending',
  created_at timestamp with time zone default timezone('utc'::text, now()) not null,
  updated_at timestamp with time zone default timezone('utc'::text, now()) not null
);

alter table public.laudus enable row level security;

create policy "Leitura pública de laudos gratuitos ou por usuários autenticados"
  on public.laudus for select
  using (free = true or auth.role() = 'authenticated');

create policy "Admins têm controle total de laudos"
  on public.laudus for all
  to authenticated
  using (
    exists (
      select 1 from public.users
      where id = auth.uid() and role = 'admin'
    )
  );

-- Tabela de Resumos (resumus)
create table public.resumus (
  id uuid default gen_random_uuid() primary key,
  images text[] default '{}',
  title text not null,
  specialty text,
  content text,
  conclusion text,
  bibliographic_references text[] default '{}',
  tags text[] default '{}',
  status text default 'pending',
  created_at timestamp with time zone default timezone('utc'::text, now()) not null,
  updated_at timestamp with time zone default timezone('utc'::text, now()) not null
);

alter table public.resumus enable row level security;

create policy "Acesso a resumos"
  on public.resumus for all
  to authenticated
  using (true);

-- Tabela de Protocolos (protocolus)
create table public.protocolus (
  id uuid default gen_random_uuid() primary key,
  images text[] default '{}',
  title text not null,
  specialty text,
  content text,
  conclusion text,
  bibliographic_references text[] default '{}',
  tags text[] default '{}',
  status text default 'pending',
  created_at timestamp with time zone default timezone('utc'::text, now()) not null,
  updated_at timestamp with time zone default timezone('utc'::text, now()) not null
);

alter table public.protocolus enable row level security;

create policy "Acesso a protocolos"
  on public.protocolus for all
  to authenticated
  using (true);

-- Função trigger para sincronizar com public.users pós inserção no auth.users
create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.users (id, name, email, role, phone, active)
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'name', 'Usuário'),
    new.email,
    coalesce(new.raw_user_meta_data->>'role', 'user'),
    new.phone,
    true
  );
  return new;
end;
$$ language plpgsql security definer;

-- Trigger para executar a função pós inserção no auth.users
create or replace trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();
