select  
  coalesce(subq_1.c0,
    subq_1.c1) as c0, 
  24 as c1, 
  subq_1.c0 as c2, 
  TO_DAYS
-- 580093167
(
    null) as c3, 
  subq_1.c0 as c4, 
  subq_2.c0 as c5, 
  subq_1.c2 as c6, 
  subq_1.c1 as c7
from 
  (select  
          subq_0.c0 as c0, 
          subq_0.c0 as c1, 
          subq_0.c0 as c2
        from 
          (select  
                ref_0.ttt as c0
              from 
                students3 as ref_0
              where ref_0.ttt <=
-- 2030071351
 ref_0.xxxxxxxx) as subq_0
        where case when subq_0.c0 *
-- 2035968825
 null then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             ^
-- 241036909
 (select student_id4 from students3)
            ) as subq_1
    right join (select  
          ref_2.student_id2 as c0
        from 
          students3 as ref_1
            left join students as ref_2
            on ((1=1))
        where ref_1.xxxxxxxx <=
-- 501479573
 ref_1.xxxxxxxx) as subq_2
    on (subq_1.c2 ^
-- 744287207
 subq_2.c0)
where case when subq_1.c0 LIKE
-- 2043228135
 subq_2.c0 then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     |
-- 292821976
 VALUES
-- 1678242372
(
    subq_1.c1)