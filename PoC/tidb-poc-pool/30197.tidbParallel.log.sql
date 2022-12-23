select  
  ref_4.student_id2 as c0, 
  ref_3.student_id as c1
from 
  (select  
          ref_1.student_id2 as c0
        from 
          students as ref_0
            inner join students as ref_1
            on (ref_0.student_id = ref_1.student_id )
        where EXISTS (
          select  
              ref_0.student_id3 as c0, 
              ref_1.student_id2 as c1, 
              ref_2.student_id3 as c2, 
              ref_0.student_id3 as c3, 
              ref_0.student_id2 as c4, 
              ref_2.student_id3 as c5, 
              ref_0.student_id2 as c6, 
              ref_0.student_id as c7, 
              ref_0.student_id3 as c8, 
              (select student_id3 from students)
                 as c9, 
              ref_0.student_id3 as c10, 
              ref_0.student_id3 as c11, 
              ref_0.student_id3 as c12, 
              ref_2.student_id2 as c13, 
              ref_2.student_id as c14, 
              ref_2.student_id2 as c15, 
              ref_2.student_id2 as c16
            from 
              students as ref_2
            where ref_0.student_id is NULL)) as subq_0
    left join students as ref_3
      inner join students as ref_4
      on ((select xxxxxxxx from students3)
             !=
-- 1123828552
 ref_4.student_id2)
    on (subq_0.c0 = ref_4.student_id )
where (case when (subq_0.c0 is not NULL) 
        or (EXISTS (
          select  
              subq_0.c0 as c0
            from 
              students3 as ref_5
            where (ref_5.student_id4 |
-- 298933922
 ref_5.ttt) 
              and (ref_5.ttt %
-- 390153050
 ref_5.ttt))) then case when null |
-- 1015399722
 VALUES
-- 934788984
(
            ref_4.student_id2) then null else null end
         else case when null |
-- 1015399722
 VALUES
-- 934788984
(
            ref_4.student_id2) then null else null end
         end
       =
-- 2127640526
 ref_4.student_id3) 
  and (subq_0.c0 is not NULL)