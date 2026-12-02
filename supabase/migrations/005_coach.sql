-- Coach als aanwezigheidsstatus (telt niet mee voor de spelerslimiet)
alter table public.attendance drop constraint if exists attendance_status_check;
alter table public.attendance add constraint attendance_status_check check (status in ('yes','maybe','no','fan','coach'));
