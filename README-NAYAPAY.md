# AJ Accessories — manual wallet checkout (free Supabase / GitHub Pages)

Checkout supports **Cash on Delivery** and manual transfers to the store's existing NayaPay destination. Customers can send the transfer using NayaPay, JazzCash, or Easypaisa; selecting an app records what the customer reports using. This is not an integration with those wallet providers or an instant payment gateway. Verify all transfers in your own wallet before changing an order's payment status.

## Supabase setup

1. Open your Supabase project and choose **SQL Editor → New query**.
2. Open `supabase-nayapay.sql` in this repository, copy the complete SQL, paste it into the editor, and click **Run**. It adds `payment_channel` to orders and creates/refreshes the private payment-proof bucket policies.
3. In **Storage → Buckets**, check that `payment-proofs` is private.
4. Check your owner profile has `role = 'owner'`, or that the owner email configured in store settings matches the account you sign in with.
5. In the site's Owner Portal, configure the Supabase project URL and **anon/public** key. Never put a `service_role` key in this website.

## Test checkout

1. Open the hosted store, sign in with a test customer account, and add an in-stock accessory to the bag.
2. Open the bag and choose **Proceed to Secure Checkout**.
3. For COD, enter customer information and place the order.
4. For wallet transfer, select the manual-transfer option, select the sender app (NayaPay, JazzCash, or Easypaisa), provide the actual transaction reference, and optionally attach a JPG, PNG, or WebP screenshot up to 5 MB.
5. Confirm the order is stored as **Awaiting Verification**, not paid. Use the confirmation page's WhatsApp button to send the full order summary.
6. Sign in as owner, inspect the order and any screenshot, confirm funds directly in your NayaPay account, and only then mark payment as verified.
7. Test a malformed phone number; checkout should ask for a Pakistani mobile number like `0312-3456789`.

## Payment destination

The checkout currently displays the existing recipient information configured in the site code:

- Account title: Muhammad Hamza Shafiq
- NayaPay number: 03199061682

Change the destination details in `naya-pay-integration.js` if they change. Do not collect or share wallet PINs, passwords, or OTPs.

## Notes and limits

- The app labels orders with IDs such as `AJ-2026-...` and stores customer/order data in Supabase.
- Customers must sign in to place orders. The anonymous browser key is expected to be public; access must be limited by Supabase RLS policies. Never expose a service-role key.
- Wallet channel and transaction reference are customer-submitted information, not proof of payment. Screenshots can be forged; verify from your own wallet.
- GitHub Pages remains static and free. Supabase free-tier limits can change; monitor project usage in Supabase. If a free project pauses or reaches a quota, database-backed checkout may become unavailable until service resumes or usage is reduced.
