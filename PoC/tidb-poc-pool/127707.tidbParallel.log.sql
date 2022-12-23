select  
  ref_2.ttt as c0, 
  ref_1.student_id3 as c1, 
  nullif(ref_8.student_id3,
    subq_0.c8) as c2, 
  ref_8.student_id2 as c3, 
  coalesce(case when (1=1) then (select student_id from students)
         else (select student_id from students)
         end
      ,
    ref_7.student_id4) as c4, 
  ref_5.student_id4 as c5, 
  subq_0.c3 as c6, 
  coalesce(ref_1.student_id2,
    ref_2.student_id4) as c7, 
  ref_7.xxxxxxxx as c8, 
  ref_1.student_id3 as c9, 
  ref_1.student_id as c10
from 
  students as ref_0
    left join students as ref_1
          left join students3 as ref_2
          on ((ref_2.ttt AND
-- 1100549177
 ref_2.ttt) 
              and (ref_1.student_id <=
-- 1525892152
 ref_1.student_id2))
        inner join students as ref_3
        on (ref_3.student_id ||
-- 113521870
 ref_2.xxxxxxxx)
      right join (select  
              ref_4.student_id2 as c0, 
              ref_4.student_id3 as c1, 
              ref_4.student_id as c2, 
              (select ttt from students3)
                 as c3, 
              (select xxxxxxxx from students3)
                 as c4, 
              ref_4.student_id3 as c5, 
              ref_4.student_id as c6, 
              ref_4.student_id as c7, 
              ref_4.student_id2 as c8
            from 
              students as ref_4
            where (1=1)) as subq_0
        inner join students3 as ref_5
            inner join students3 as ref_6
              left join students3 as ref_7
              on (ref_7.student_id4 MOD
-- 668196202
 ref_6.xxxxxxxx)
            on (ref_7.ttt %
-- 2098076555
 ref_6.student_id4)
          inner join students as ref_8
          on (ref_7.student_id4 = ref_8.student_id )
        on (subq_0.c7 = ref_5.student_id4 )
      on (ref_7.xxxxxxxx XOR
-- 756281488
 ref_6.xxxxxxxx)
    on (ref_0.student_id2 = subq_0.c0 )
where (VALUES
-- 17762121
(
      subq_0.c2) OR
-- 1604666431
 ref_6.ttt) 
  and (ref_2.xxxxxxxx /
-- 573854393
 (select student_id4 from students3)
      )