select  
  ref_3.student_id3 as c0
from 
  students3 as ref_0
      left join students as ref_1
      on (ref_0.student_id4 = ref_1.student_id )
    left join (select  
            ref_2.student_id as c0, 
            ref_2.student_id as c1, 
            ref_2.student_id as c2, 
            ref_2.student_id2 as c3, 
            ref_2.student_id3 as c4, 
            ref_2.student_id as c5, 
            ref_2.student_id3 as c6, 
            ref_2.student_id3 as c7, 
            ref_2.student_id3 as c8
          from 
            students as ref_2
          where null <=
-- 238962600
 65) as subq_0
      inner join students as ref_3
        inner join (select  
              ref_4.xxxxxxxx as c0, 
              ref_4.ttt as c1, 
              ref_4.xxxxxxxx as c2, 
              ref_4.ttt as c3
            from 
              students3 as ref_4
            where ref_4.ttt is NULL) as subq_1
        on (((1=1)) 
            and (ref_3.student_id AND
-- 235649157
 subq_1.c0))
      on ((subq_1.c0 =
-- 780821396
 subq_1.c0) 
          and ((ref_3.student_id !=
-- 1303455736
 subq_1.c2) 
            or ((select ttt from students3)
                 !=
-- 1804289383
 subq_1.c3)))
    on (subq_0.c8 &&
-- 593209441
 ref_0.ttt)
where (((VALUES
-- 1778818446
(
          ref_1.student_id3) !=
-- 1957747793
 subq_0.c2) 
      and (69 is NULL)) 
    or ((97 is not NULL) 
      or (subq_1.c3 ^
-- 1645933681
 ref_1.student_id3))) 
  or (subq_0.c8 is NULL)