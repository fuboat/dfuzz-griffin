select cast('"\u0000"' as json);
select cast('"\uaBcD"' as json);
select cast('"\u0045"' as jsonb);
select len(cast(cast('"\uaBcD"' as jsonb) as text));
