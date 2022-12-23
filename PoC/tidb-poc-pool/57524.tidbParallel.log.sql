select  
  case when subq_0.c4 <
-- 157840563
 case when subq_0.c2 is NULL then null else null end
         then subq_0.c3 else subq_0.c3 end
     as c0, 
  LOCATE
-- 363722895
(
    subq_0.c3,
    subq_0.c5) as c1
from 
  (select  
        ref_2.xxxxxxxx as c0, 
        ref_0.student_id as c1, 
        ref_3.xxxxxxxx as c2, 
        ref_3.xxxxxxxx as c3, 
        71 as c4, 
        ref_3.student_id4 as c5
      from 
        students as ref_0
            left join students3 as ref_1
            on (ref_0.student_id3 = ref_1.student_id4 )
          inner join students3 as ref_2
            inner join students3 as ref_3
            on (EXISTS (
                select  
                    ref_3.ttt as c0, 
                    ref_4.student_id3 as c1, 
                    ref_2.ttt as c2, 
                    ref_4.student_id3 as c3, 
                    (select xxxxxxxx from students3)
                       as c4
                  from 
                    students as ref_4
                  where (ref_2.student_id4 is not NULL) 
                    and (ref_4.student_id2 is not NULL)))
          on (ref_2.ttt /
-- 1490865220
 ref_3.student_id4)
      where ref_0.student_id3 &&
-- 1630692812
 nullif(ref_3.ttt,
          VALUES
-- 466728141
(
            ref_0.student_id3))) as subq_0
where null |
-- 382839441
 subq_0.c1