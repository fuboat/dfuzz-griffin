select  
  subq_0.c1 as c0, 
  ref_3.student_id as c1, 
  case when ref_0.student_id4 ^
-- 2041191228
 case when (ref_0.ttt OR
-- 298933922
 subq_0.c0) 
          and (subq_0.c7 XOR
-- 921677093
 null) then ref_4.student_id else ref_4.student_id end
         then subq_0.c8 else subq_0.c8 end
     as c2, 
  47 as c3
from 
  students3 as ref_0
    left join (select  
              ref_1.student_id4 as c0, 
              ref_1.xxxxxxxx as c1, 
              (select student_id from students)
                 as c2, 
              ref_1.student_id4 as c3, 
              ref_1.ttt as c4, 
              ref_1.xxxxxxxx as c5, 
              ref_1.student_id4 as c6, 
              ref_1.ttt as c7, 
              ref_1.student_id4 as c8
            from 
              students3 as ref_1
            where (((ref_1.xxxxxxxx is NULL) 
                  and (ref_1.xxxxxxxx *
-- 901761793
 ref_1.ttt)) 
                or (ref_1.ttt LIKE
-- 157734505
 ref_1.ttt)) 
              and (EXISTS (
                select  
                    ref_1.xxxxxxxx as c0, 
                    ref_1.ttt as c1, 
                    ref_2.xxxxxxxx as c2, 
                    ref_2.student_id4 as c3, 
                    ref_1.xxxxxxxx as c4, 
                    ref_1.student_id4 as c5
                  from 
                    students3 as ref_2
                  where ref_1.xxxxxxxx ||
-- 810418009
 ref_1.ttt))) as subq_0
        inner join students as ref_3
        on (subq_0.c7 |
-- 89495988
 subq_0.c5)
      inner join students as ref_4
      on (ref_4.student_id3 is not NULL)
    on ((select xxxxxxxx from students3)
           /
-- 239125872
 ref_0.xxxxxxxx)
where (ref_0.xxxxxxxx <>
-- 891667319
 ref_0.xxxxxxxx) 
  and ((VALUES
-- 417189586
(
        subq_0.c1) &
-- 1338803123
 subq_0.c5) 
    or ((subq_0.c4 AND
-- 161088276
 (select student_id from students)
          ) 
      and (subq_0.c7 >=
-- 1927874975
 subq_0.c4)))