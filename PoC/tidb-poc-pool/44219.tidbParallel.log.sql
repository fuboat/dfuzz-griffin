select  
  subq_0.c3 as c0, 
  subq_0.c4 as c1, 
  subq_0.c2 as c2, 
  subq_0.c3 as c3, 
  subq_0.c4 as c4
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_2.student_id3 as c1, 
        ref_0.student_id4 as c2, 
        ref_2.student_id2 as c3, 
        ref_1.student_id as c4
      from 
        students3 as ref_0
          right join students as ref_1
            inner join students as ref_2
            on (null >=
-- 452867621
 (select ttt from students3)
                  )
          on (ref_0.xxxxxxxx !=
-- 2145174067
 ref_1.student_id3)
      where ((EXISTS (
            select  
                ref_1.student_id3 as c0, 
                ref_0.student_id4 as c1, 
                ref_2.student_id as c2, 
                ref_0.xxxxxxxx as c3, 
                ref_1.student_id2 as c4, 
                ref_0.ttt as c5, 
                ref_1.student_id as c6, 
                ref_3.student_id3 as c7, 
                ref_2.student_id as c8, 
                ref_2.student_id2 as c9
              from 
                students as ref_3
              where ref_2.student_id XOR
-- 2137100237
 ref_2.student_id)) 
          or (ref_0.ttt is NULL)) 
        or ((ref_0.xxxxxxxx !=
-- 2145174067
 ref_2.student_id) 
          and (ref_1.student_id is NULL))) as subq_0
where case when subq_0.c0 &
-- 1411549676
 coalesce(case when (1<>1) then null else null end
          ,
        null) then VALUES
-- 326127303
(
      subq_0.c4) else VALUES
-- 326127303
(
      subq_0.c4) end
     *
-- 1409959708
 subq_0.c0