select  
  case when subq_0.c0 is NULL then coalesce(nullif(subq_0.c1,
        null),
      subq_0.c1) else coalesce(nullif(subq_0.c1,
        null),
      subq_0.c1) end
     as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2
from 
  (select  
        ref_4.ttt as c0, 
        ref_0.ttt as c1, 
        ref_1.ttt as c2
      from 
        students3 as ref_0
            right join students3 as ref_1
            on (ref_0.student_id4 = ref_1.student_id4 )
          inner join students3 as ref_2
            right join students as ref_3
              left join students3 as ref_4
              on (ref_4.xxxxxxxx LIKE
-- 70636429
 ref_4.ttt)
            on ((1=1))
          on (ref_0.xxxxxxxx = ref_4.xxxxxxxx )
      where (select xxxxxxxx from students3)
           %
-- 1827336327
 ref_4.student_id4) as subq_0
where (subq_0.c2 ||
-- 151519934
 DATE_FORMAT
-- 1764892438
(
      4,
      RIGHT
-- 1207774949
(
        5,
        subq_0.c1))) 
  and ((subq_0.c2 is not NULL) 
    or (VALUES
-- 472493080
(
        subq_0.c1) >=
-- 501772890
 (select xxxxxxxx from students3)
        ))