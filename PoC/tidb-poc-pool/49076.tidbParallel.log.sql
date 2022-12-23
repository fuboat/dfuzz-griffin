select  
  subq_1.c8 as c0
from 
  (select  
          (select student_id3 from students)
             as c0
        from 
          students3 as ref_0
              left join students3 as ref_1
                  right join students as ref_2
                  on (ref_1.student_id4 = ref_2.student_id )
                left join students3 as ref_3
                on (ref_2.student_id2 = ref_3.student_id4 )
              on (ref_0.xxxxxxxx is not NULL)
            inner join students as ref_4
            on (((1=1)) 
                and (ref_0.ttt AND
-- 1065261921
 (select ttt from students3)
                    ))
        where (ref_2.student_id3 OR
-- 1575655191
 ref_1.ttt) 
          and ((ref_0.ttt AND
-- 1065261921
 ref_0.ttt) 
            or (ref_0.student_id4 /
-- 1635051986
 ref_3.xxxxxxxx))) as subq_0
    left join (select  
          ref_5.xxxxxxxx as c0, 
          ref_5.student_id4 as c1, 
          ref_5.student_id4 as c2, 
          (select student_id4 from students3)
             as c3, 
          ref_5.student_id4 as c4, 
          ref_5.ttt as c5, 
          ref_5.student_id4 as c6, 
          ref_5.student_id4 as c7, 
          ref_5.ttt as c8, 
          ref_5.xxxxxxxx as c9, 
          ref_5.ttt as c10
        from 
          students3 as ref_5
        where ref_5.ttt >
-- 370751884
 ref_5.student_id4) as subq_1
    on (subq_0.c0 = subq_1.c1 )
where LEFT
-- 2059652950
(
    subq_0.c0,
    VALUES
-- 466728141
(
      subq_1.c0)) is NULL