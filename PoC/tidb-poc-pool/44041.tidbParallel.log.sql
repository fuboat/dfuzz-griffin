select  
  27 as c0, 
  subq_1.c5 as c1, 
  subq_1.c0 as c2, 
  subq_1.c1 as c3, 
  DATEDIFF
-- 1031207394
(
    null,
    (select ttt from students3)
      ) as c4, 
  subq_1.c5 as c5
from 
  (select  
        subq_0.c3 as c0, 
        subq_0.c3 as c1, 
        exp
-- 614344774
(
          subq_0.c7) as c2, 
        case when ((select ttt from students3)
                 XOR
-- 2045826607
 subq_0.c7) 
            and ((subq_0.c1 <>
-- 638422090
 (select ttt from students3)
                  ) 
              or ((select student_id4 from students3)
                   is NULL)) then subq_0.c4 else subq_0.c4 end
           as c3, 
        subq_0.c10 as c4, 
        subq_0.c6 as c5, 
        subq_0.c0 as c6, 
        subq_0.c3 as c7
      from 
        (select  
              ref_0.student_id3 as c0, 
              ref_1.student_id as c1, 
              ref_0.student_id as c2, 
              ref_0.student_id2 as c3, 
              ref_1.student_id as c4, 
              ref_0.student_id as c5, 
              ref_0.student_id2 as c6, 
              (select xxxxxxxx from students3)
                 as c7, 
              ref_0.student_id3 as c8, 
              ref_1.student_id3 as c9, 
              ref_0.student_id3 as c10
            from 
              students as ref_0
                right join students as ref_1
                on (ref_0.student_id3 = ref_1.student_id )
            where ref_1.student_id2 *
-- 1231192379
 34) as subq_0
      where 26 !=
-- 35005211
 case when subq_0.c7 &
-- 1036140795
 subq_0.c4 then subq_0.c7 else subq_0.c7 end
          ) as subq_1
where VALUES
-- 332682669
(
    subq_1.c1) ||
-- 1910300925
 case when subq_1.c1 >
-- 630668850
 subq_1.c5 then null else null end
    