select  
  coalesce(ref_0.student_id4,
    subq_0.c5) as c0, 
  (select student_id from students)
     as c1, 
  subq_0.c7 as c2, 
  ref_0.student_id4 as c3
from 
  students3 as ref_0
      inner join (select  
            ref_1.xxxxxxxx as c0, 
            (select ttt from students3)
               as c1, 
            ref_2.student_id3 as c2, 
            ref_2.student_id2 as c3, 
            ref_1.ttt as c4, 
            ref_1.student_id4 as c5, 
            ref_1.student_id4 as c6, 
            ref_2.student_id2 as c7
          from 
            students3 as ref_1
              left join students as ref_2
              on (ref_1.ttt LIKE
-- 1473144500
 ref_1.xxxxxxxx)
          where EXISTS (
            select distinct 
                ref_3.student_id4 as c0, 
                ref_2.student_id as c1, 
                ref_3.ttt as c2, 
                ref_1.xxxxxxxx as c3, 
                ref_2.student_id as c4, 
                33 as c5, 
                ref_2.student_id2 as c6, 
                ref_1.ttt as c7
              from 
                students3 as ref_3
              where ref_1.xxxxxxxx is NULL)) as subq_0
      on ((ref_0.ttt is NULL) 
          or (subq_0.c7 OR
-- 1857756970
 ref_0.ttt))
    inner join (select  
          ref_4.student_id2 as c0
        from 
          students as ref_4
        where (((1=1)) 
            and (null /
-- 387346491
 null)) 
          and (((1=1)) 
            or ((select ttt from students3)
                 /
-- 387346491
 null))) as subq_1
    on (subq_0.c6 = subq_1.c0 )
where (ref_0.student_id4 is NULL) 
  or (((QUOTE
-- 1906423611
(
          subq_0.c0) MOD
-- 1407392292
 subq_0.c4) 
      or (subq_0.c1 !=
-- 1957747793
 subq_0.c7)) 
    and (case when subq_0.c6 >
-- 1566288819
 subq_0.c3 then VALUES
-- 1675439379
(
          subq_0.c7) else VALUES
-- 1675439379
(
          subq_0.c7) end
         ^
-- 1645933681
 subq_0.c7))