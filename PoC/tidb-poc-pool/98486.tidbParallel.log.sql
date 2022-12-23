select  
  subq_0.c1 as c0, 
  57 as c1, 
  subq_0.c1 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c1 as c5, 
  subq_0.c0 as c6
from 
  (select  
        ref_0.student_id as c0, 
        ref_2.student_id4 as c1
      from 
        students as ref_0
          left join students as ref_1
            left join students3 as ref_2
            on (((ref_2.ttt &
-- 1134433230
 ref_2.ttt) 
                  and (ref_1.student_id2 &&
-- 1544459256
 ref_1.student_id3)) 
                or (ref_2.student_id4 AND
-- 1221005857
 ref_2.xxxxxxxx))
          on (ref_0.student_id2 = ref_1.student_id )
      where (ref_2.student_id4 is not NULL) 
        or (VALUES
-- 1175376493
(
            ref_1.student_id3) <=
-- 1804854228
 ref_2.student_id4)) as subq_0
where (case when JSON_ARRAY
-- 991857006
(
          subq_0.c0,
          (select ttt from students3)
            ) >
-- 1750946360
 CRC32
-- 1736824539
(
          case when subq_0.c0 is not NULL then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) then null else null end
       MOD
-- 1714066612
 case when (subq_0.c1 >
-- 1394533748
 subq_0.c0) 
        and (null <=
-- 145142792
 (select xxxxxxxx from students3)
            ) then PERIOD_DIFF
-- 2128232714
(
        subq_0.c0,
        case when subq_0.c0 LIKE
-- 935390716
 null then MINUTE
-- 704882678
(
            (select xxxxxxxx from students3)
              ) else MINUTE
-- 704882678
(
            (select xxxxxxxx from students3)
              ) end
          ) else PERIOD_DIFF
-- 2128232714
(
        subq_0.c0,
        case when subq_0.c0 LIKE
-- 935390716
 null then MINUTE
-- 704882678
(
            (select xxxxxxxx from students3)
              ) else MINUTE
-- 704882678
(
            (select xxxxxxxx from students3)
              ) end
          ) end
      ) 
  and (null OR
-- 591209039
 case when subq_0.c1 %
-- 2143288218
 ELT
-- 1134635592
(
          null,
          subq_0.c1) then subq_0.c1 else subq_0.c1 end
      )