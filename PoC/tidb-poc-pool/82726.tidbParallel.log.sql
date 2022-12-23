select  
  subq_0.c0 as c0
from 
  (select  
          ref_0.student_id3 as c0
        from 
          students as ref_0
        where ((ref_0.student_id3 !=
-- 811884648
 (select ttt from students3)
                ) 
            and (ref_0.student_id3 |
-- 1195141128
 (select xxxxxxxx from students3)
                )) 
          and (ref_0.student_id3 is NULL)) as subq_0
    left join (select  
          ref_1.student_id3 as c0, 
          ref_1.student_id2 as c1
        from 
          students as ref_1
            right join students as ref_2
            on (ref_2.student_id2 MOD
-- 1706054473
 ref_1.student_id)
        where ref_1.student_id3 >=
-- 1976841203
 VALUES
-- 337480938
(
            ref_2.student_id2)) as subq_1
    on (subq_0.c0 = subq_1.c0 )
where (subq_0.c0 is not NULL) 
  or (EXISTS (
    select  
        59 as c0, 
        subq_1.c1 as c1, 
        subq_1.c0 as c2
      from 
        students3 as ref_3
      where ref_3.ttt ||
-- 1916946226
 case when subq_0.c0 MOD
-- 1706054473
 subq_0.c0 then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
          ))