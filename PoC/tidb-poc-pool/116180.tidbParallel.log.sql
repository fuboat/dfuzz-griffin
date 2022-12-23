select  
  subq_0.c3 as c0, 
  (select student_id3 from students)
     as c1, 
  subq_0.c6 as c2, 
  subq_0.c3 as c3, 
  subq_0.c3 as c4, 
  subq_0.c8 as c5, 
  coalesce(nullif(subq_0.c0,
      (select student_id from students)
        ),
    89) as c6, 
  subq_0.c2 as c7
from 
  (select  
        ref_2.student_id as c0, 
        (select student_id2 from students)
           as c1, 
        (select student_id from students)
           as c2, 
        ref_2.student_id3 as c3, 
        (select student_id4 from students3)
           as c4, 
        ref_0.ttt as c5, 
        ref_3.student_id as c6, 
        ref_0.student_id4 as c7, 
        ref_2.student_id3 as c8
      from 
        students3 as ref_0
          left join students as ref_1
              inner join students as ref_2
                right join students as ref_3
                on (ref_3.student_id3 =
-- 555996658
 (select student_id4 from students3)
                      )
              on (ref_1.student_id3 = ref_2.student_id )
            inner join students3 as ref_4
            on (ref_4.ttt MOD
-- 410409117
 ref_4.ttt)
          on (ref_0.student_id4 = ref_3.student_id )
      where ref_0.ttt OR
-- 318561886
 ref_3.student_id2) as subq_0
where (subq_0.c5 ^
-- 1272796157
 coalesce(case when subq_0.c2 is not NULL then case when (select xxxxxxxx from students3)
               <>
-- 1469262009
 subq_0.c6 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when (select xxxxxxxx from students3)
               <>
-- 1469262009
 subq_0.c6 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
        ,
      degrees
-- 1012354718
(
        null))) 
  or (VALUES
-- 962564682
(
      subq_0.c5) =
-- 570073850
 subq_0.c4)