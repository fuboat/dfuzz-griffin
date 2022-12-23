select  
  ref_3.ttt as c0, 
  subq_1.c2 as c1, 
  ref_2.student_id as c2, 
  coalesce(ref_3.xxxxxxxx,
    ref_4.xxxxxxxx) as c3, 
  ref_2.student_id3 as c4
from 
  (select  
                ref_0.student_id3 as c0
              from 
                students as ref_0
              where EXISTS (
                select  
                    ref_1.ttt as c0, 
                    ref_1.xxxxxxxx as c1
                  from 
                    students3 as ref_1
                  where ref_1.xxxxxxxx %
-- 135497281
 ref_1.ttt)) as subq_0
          inner join students as ref_2
          on (ref_2.student_id3 >
-- 524688209
 (select student_id from students)
                )
        left join students3 as ref_3
        on (ref_3.ttt &
-- 84353895
 ref_3.ttt)
      inner join students3 as ref_4
      on (ref_4.ttt is NULL)
    inner join (select  
          ref_5.student_id3 as c0, 
          ref_5.student_id as c1, 
          ref_5.student_id3 as c2
        from 
          students as ref_5
        where (1<>1)) as subq_1
    on (ref_2.student_id2 is not NULL)
where case when (ref_4.xxxxxxxx is not NULL) 
      and (ref_3.xxxxxxxx LIKE
-- 12260289
 ref_4.xxxxxxxx) then ref_4.xxxxxxxx else ref_4.xxxxxxxx end
     >
-- 105575579
 VALUES
-- 1001271361
(
    ref_3.ttt)