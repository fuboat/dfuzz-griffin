select  
  subq_0.c1 as c0, 
  (select xxxxxxxx from students3)
     as c1
from 
  (select  
        ref_1.student_id as c0, 
        ref_2.student_id4 as c1, 
        ref_6.xxxxxxxx as c2
      from 
        students3 as ref_0
              inner join students as ref_1
                  left join students3 as ref_2
                  on (ref_1.student_id3 = ref_2.student_id4 )
                inner join students as ref_3
                on ((ref_2.ttt <=
-- 1795584510
 ref_2.xxxxxxxx) 
                    or ((1=1)))
              on (ref_3.student_id is NULL)
            inner join students as ref_4
            on (EXISTS (
                select  
                    ref_2.student_id4 as c0, 
                    ref_4.student_id3 as c1, 
                    ref_5.student_id as c2, 
                    ref_4.student_id2 as c3, 
                    ref_4.student_id3 as c4, 
                    ref_5.student_id as c5, 
                    ref_4.student_id2 as c6, 
                    ref_3.student_id2 as c7
                  from 
                    students as ref_5
                  where (1<>1)))
          left join students3 as ref_6
          on (ref_4.student_id3 = ref_6.student_id4 )
      where ref_2.xxxxxxxx >
-- 1167684648
 ref_4.student_id3) as subq_0
where subq_0.c1 &
-- 264207305
 nullif(case when subq_0.c2 is not NULL then (select ttt from students3)
         else (select ttt from students3)
         end
      ,
    case when (select ttt from students3)
           <=
-- 373726327
 (select ttt from students3)
           then VALUES
-- 1220044514
(
        subq_0.c0) else VALUES
-- 1220044514
(
        subq_0.c0) end
      )