select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_3.ttt as c1
      from 
        students as ref_0
          inner join students as ref_1
            left join students as ref_2
              left join students3 as ref_3
              on (((ref_3.ttt *
-- 722826738
 ref_2.student_id) 
                    or (ref_3.ttt ||
-- 2004149934
 ref_3.ttt)) 
                  and ((select xxxxxxxx from students3)
                       >
-- 946260023
 ref_3.xxxxxxxx))
            on (ref_1.student_id2 = ref_3.student_id4 )
          on ((1<>1))
      where (ref_1.student_id3 OR
-- 499059495
 ref_1.student_id3) 
        and (ref_2.student_id2 <
-- 2008112912
 VALUES
-- 1100586353
(
            ref_2.student_id))) as subq_0
where (EXISTS (
    select  
        subq_0.c0 as c0, 
        subq_1.c9 as c1, 
        56 as c2, 
        subq_1.c10 as c3
      from 
        (select  
              subq_0.c0 as c0, 
              subq_0.c1 as c1, 
              subq_0.c1 as c2, 
              subq_0.c1 as c3, 
              ref_4.student_id2 as c4, 
              subq_0.c1 as c5, 
              subq_0.c1 as c6, 
              subq_0.c1 as c7, 
              ref_4.student_id as c8, 
              subq_0.c1 as c9, 
              subq_0.c0 as c10, 
              ref_4.student_id2 as c11, 
              ref_4.student_id as c12, 
              subq_0.c1 as c13, 
              subq_0.c0 as c14, 
              subq_0.c1 as c15, 
              subq_0.c0 as c16, 
              subq_0.c1 as c17, 
              ref_4.student_id2 as c18, 
              subq_0.c0 as c19, 
              ref_4.student_id as c20, 
              6 as c21
            from 
              students as ref_4
            where (select xxxxxxxx from students3)
                 <
-- 820964807
 ref_4.student_id3) as subq_1
      where subq_1.c13 |
-- 1171574465
 LEFT
-- 1371200075
(
          subq_1.c2,
          subq_1.c3))) 
  or (subq_0.c1 >
-- 1221882532
 case when subq_0.c0 |
-- 659012595
 subq_0.c0 then null else null end
      )