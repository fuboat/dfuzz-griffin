select  
  ref_0.student_id4 as c0, 
  ref_1.student_id2 as c1, 
  case when (((1=1)) 
        and (EXISTS (
          select  
              (select student_id4 from students3)
                 as c0, 
              ref_3.student_id2 as c1, 
              ref_3.student_id as c2, 
              ref_1.student_id2 as c3, 
              ref_0.student_id4 as c4, 
              34 as c5, 
              ref_0.xxxxxxxx as c6, 
              ref_2.ttt as c7, 
              ref_2.ttt as c8, 
              77 as c9, 
              ref_1.student_id3 as c10
            from 
              students as ref_3
            where (1=1)))) 
      or (ref_1.student_id is NULL) then ref_0.ttt else ref_0.ttt end
     as c2, 
  ref_2.ttt as c3, 
  ref_1.student_id3 as c4, 
  case when ref_1.student_id3 ^
-- 1452070592
 ref_0.ttt then ref_1.student_id2 else ref_1.student_id2 end
     as c5, 
  ref_2.student_id4 as c6, 
  ref_1.student_id2 as c7, 
  ref_1.student_id as c8
from 
  students3 as ref_0
    inner join students as ref_1
      right join students3 as ref_2
      on (ref_1.student_id = ref_2.student_id4 )
    on (VALUES
-- 1603274073
(
          ref_1.student_id2) /
-- 1390616993
 ref_0.ttt)
where ref_2.student_id4 /
-- 1390616993
 ref_0.ttt