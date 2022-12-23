select  
  ref_3.xxxxxxxx as c0
from 
  students3 as ref_0
        inner join students as ref_1
        on (ref_0.xxxxxxxx &
-- 768670778
 ref_0.ttt)
      left join students3 as ref_2
        right join students3 as ref_3
        on (ref_2.student_id4 &&
-- 131784242
 ref_2.student_id4)
      on (null |
-- 455388393
 ref_0.xxxxxxxx)
    inner join (select  
            ref_4.student_id2 as c0, 
            ref_4.student_id2 as c1, 
            ref_4.student_id3 as c2, 
            ref_4.student_id3 as c3, 
            ref_4.student_id3 as c4, 
            ref_4.student_id3 as c5, 
            ref_4.student_id as c6, 
            ref_4.student_id3 as c7, 
            ref_4.student_id3 as c8, 
            ref_4.student_id2 as c9, 
            ref_4.student_id as c10
          from 
            students as ref_4
          where (select ttt from students3)
               ^
-- 882931519
 (select ttt from students3)
              ) as subq_0
      left join (select  
            ref_5.ttt as c0, 
            ref_6.student_id2 as c1, 
            ref_6.student_id3 as c2, 
            ref_5.student_id4 as c3
          from 
            students3 as ref_5
              inner join students as ref_6
              on ((ref_5.xxxxxxxx /
-- 332598869
 ref_5.ttt) 
                  or (ref_6.student_id3 is not NULL))
          where (select xxxxxxxx from students3)
               >
-- 371616080
 (select xxxxxxxx from students3)
              ) as subq_1
      on (((select xxxxxxxx from students3)
               is not NULL) 
          or ((select xxxxxxxx from students3)
               >
-- 666164020
 subq_1.c0))
    on (ref_1.student_id3 = subq_1.c1 )
where ref_0.xxxxxxxx &
-- 1651559901
 VALUES
-- 134406340
(
    ref_3.xxxxxxxx)