select  
  subq_0.c0 as c0, 
  (select student_id3 from students)
     as c1, 
  subq_0.c5 as c2, 
  ref_0.xxxxxxxx as c3, 
  ref_0.student_id4 as c4, 
  subq_0.c2 as c5
from 
  students3 as ref_0
    right join (select  
          ref_3.xxxxxxxx as c0, 
          ref_1.ttt as c1, 
          ref_1.ttt as c2, 
          ref_2.student_id3 as c3, 
          ref_3.ttt as c4, 
          ref_1.xxxxxxxx as c5, 
          ref_1.ttt as c6, 
          ref_1.ttt as c7
        from 
          students3 as ref_1
                right join students as ref_2
                on (ref_1.student_id4 ||
-- 1677552320
 ref_1.ttt)
              right join students3 as ref_3
              on (ref_1.student_id4 = ref_3.student_id4 )
            inner join students3 as ref_4
            on (ref_4.xxxxxxxx AND
-- 2147230544
 ref_3.xxxxxxxx)
        where ref_4.ttt <>
-- 881159869
 ref_3.xxxxxxxx) as subq_0
    on ((select ttt from students3)
           /
-- 1800736888
 subq_0.c1)
where subq_0.c0 %
-- 1742515515
 JSON_QUOTE
-- 1398067868
(
    case when subq_0.c6 =
-- 2017163800
 ref_0.student_id4 then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
      )