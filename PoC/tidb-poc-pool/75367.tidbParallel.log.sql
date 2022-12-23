select  
  ref_2.student_id4 as c0, 
  ref_2.ttt as c1, 
  ref_2.student_id4 as c2, 
  coalesce(case when EXISTS (
        select  
            subq_1.c3 as c0, 
            ref_5.student_id2 as c1, 
            ref_0.student_id as c2, 
            ref_2.xxxxxxxx as c3, 
            subq_1.c3 as c4
          from 
            students as ref_5
          where subq_0.c6 &
-- 1939309556
 subq_0.c2) then subq_0.c7 else subq_0.c7 end
      ,
    subq_1.c2) as c3, 
  encode
-- 817114752
(
    subq_0.c6,
    subq_0.c6) as c4, 
  ref_0.student_id as c5, 
  subq_1.c0 as c6, 
  subq_1.c2 as c7, 
  30 as c8, 
  case when ref_3.student_id3 is not NULL then ref_0.student_id else ref_0.student_id end
     as c9, 
  case when subq_1.c1 &
-- 1939309556
 subq_0.c1 then ref_2.student_id4 else ref_2.student_id4 end
     as c10, 
  ref_2.ttt as c11, 
  subq_1.c3 as c12, 
  ref_0.student_id3 as c13
from 
  students as ref_0
    left join (select  
              ref_1.student_id as c0, 
              19 as c1, 
              ref_1.student_id3 as c2, 
              ref_1.student_id2 as c3, 
              ref_1.student_id as c4, 
              ref_1.student_id as c5, 
              (select ttt from students3)
                 as c6, 
              ref_1.student_id as c7, 
              ref_1.student_id3 as c8, 
              ref_1.student_id3 as c9, 
              ref_1.student_id3 as c10
            from 
              students as ref_1
            where (1=1)) as subq_0
        left join students3 as ref_2
        on (subq_0.c7 = ref_2.student_id4 )
      right join students as ref_3
        right join (select  
              ref_4.student_id4 as c0, 
              ref_4.ttt as c1, 
              (select student_id4 from students3)
                 as c2, 
              ref_4.ttt as c3
            from 
              students3 as ref_4
            where ref_4.student_id4 |
-- 1561397607
 ref_4.student_id4) as subq_1
        on (subq_1.c0 *
-- 1769130908
 subq_1.c0)
      on ((((ref_3.student_id is not NULL) 
              or (ref_3.student_id is NULL)) 
            and ((ref_2.xxxxxxxx /
-- 2002144529
 ref_2.xxxxxxxx) 
              and (subq_0.c0 AND
-- 330588736
 subq_0.c6))) 
          and (ref_2.ttt MOD
-- 1821351989
 subq_1.c3))
    on (subq_1.c3 <
-- 402263674
 ref_2.xxxxxxxx)
where VALUES
-- 915427417
(
    ref_2.ttt) =
-- 1820456432
 case when null ^
-- 799009241
 (select ttt from students3)
         then subq_0.c6 else subq_0.c6 end
    