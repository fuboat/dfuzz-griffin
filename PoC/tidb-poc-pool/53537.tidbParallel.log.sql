select  
  subq_1.c9 as c0, 
  case when EXISTS (
      select  
          ref_4.xxxxxxxx as c0, 
          subq_0.c2 as c1, 
          ref_1.student_id4 as c2, 
          ref_3.xxxxxxxx as c3, 
          ref_1.xxxxxxxx as c4
        from 
          students3 as ref_4
        where (ref_3.xxxxxxxx MOD
-- 1156819037
 subq_0.c5) 
          and (subq_1.c3 AND
-- 2088191858
 subq_1.c10)) then CONCAT
-- 1234622561
(
      subq_0.c3,
      subq_0.c3) else CONCAT
-- 1234622561
(
      subq_0.c3,
      subq_0.c3) end
     as c1, 
  nullif(subq_0.c8,
    subq_0.c1) as c2, 
  coalesce(ref_1.student_id4,
    subq_0.c1) as c3
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.student_id4 as c1, 
          (select student_id2 from students)
             as c2, 
          ref_0.student_id4 as c3, 
          ref_0.ttt as c4, 
          case when ref_0.student_id4 LIKE
-- 520307084
 ref_0.ttt then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
             as c5, 
          ref_0.ttt as c6, 
          (select student_id4 from students3)
             as c7, 
          ref_0.student_id4 as c8
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx AND
-- 147650671
 ref_0.student_id4) as subq_0
    inner join students3 as ref_1
        right join (select  
              ref_2.ttt as c0, 
              91 as c1, 
              ref_2.ttt as c2, 
              43 as c3, 
              ref_2.xxxxxxxx as c4, 
              ref_2.ttt as c5, 
              ref_2.xxxxxxxx as c6, 
              ref_2.student_id4 as c7, 
              ref_2.ttt as c8, 
              ref_2.ttt as c9, 
              ref_2.ttt as c10, 
              ref_2.xxxxxxxx as c11, 
              ref_2.student_id4 as c12
            from 
              students3 as ref_2
            where ref_2.xxxxxxxx <=
-- 400215320
 ref_2.student_id4) as subq_1
        on (subq_1.c1 ^
-- 1477207840
 subq_1.c10)
      right join students3 as ref_3
      on (null &&
-- 73090285
 subq_1.c9)
    on (((ref_1.student_id4 /
-- 1918828264
 (select ttt from students3)
              ) 
          or ((1=1))) 
        and (subq_0.c3 is not NULL))
where (VALUES
-- 621031862
(
      subq_0.c0) /
-- 1617685720
 subq_1.c7) 
  or (subq_0.c5 >=
-- 1190970592
 ref_1.ttt)