-- Manual wallet-transfer checkout additions for AJ Accessories.
-- Run in Supabase SQL Editor. Additive and safe to re-run.
-- JazzCash/Easypaisa are customer transfer apps; the store receives funds at
-- its existing NayaPay destination and verifies each payment manually.

alter table public.orders
  add column if not exists payment_channel text;

comment on column public.orders.payment_channel is
  'Wallet app the customer says they used to transfer funds: NayaPay, JazzCash, or Easypaisa. This is not payment verification.';

-- Keep proof uploads private and limited to the authenticated user's own folder.
insert into storage.buckets (id, name, public)
values ('payment-proofs', 'payment-proofs', false)
on conflict (id) do update set public = false;

drop policy if exists "Customers upload own payment proofs" on storage.objects;
create policy "Customers upload own payment proofs"
on storage.objects for insert to authenticated
with check (
  bucket_id = 'payment-proofs'
  and (storage.foldername(name))[1] = auth.uid()::text
);

drop policy if exists "Customers view own payment proofs" on storage.objects;
create policy "Customers view own payment proofs"
on storage.objects for select to authenticated
using (
  bucket_id = 'payment-proofs'
  and (storage.foldername(name))[1] = auth.uid()::text
);

drop policy if exists "Owners view payment proofs" on storage.objects;
create policy "Owners view payment proofs"
on storage.objects for select to authenticated
using (
  bucket_id = 'payment-proofs'
  and exists (
    select 1 from public.profiles
    where profiles.id = auth.uid()
      and profiles.role = 'owner'
  )
);
