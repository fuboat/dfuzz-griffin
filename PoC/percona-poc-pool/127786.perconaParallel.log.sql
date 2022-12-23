select  
  subq_1.c3 as c0, 
  subq_1.c7 as c1, 
  (select ttt from students3)
     as c2, 
  subq_1.c3 as c3
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c1 as c1, 
        case when EXISTS (
            select  
                ref_3.ttt as c0, 
                87 as c1
              from 
                students3 as ref_3
                  inner join students as ref_4
                  on ((1=1))
              where (subq_0.c1 is NULL) 
                or ((ref_4.student_id3 &
-- 1923277578
 ref_3.ttt) 
                  and ((ref_3.ttt !=
-- 1972740481
 ref_3.ttt) 
                    and (ref_3.ttt <
-- 1570784101
 subq_0.c1)))) then 79 else 79 end
           as c2, 
        subq_0.c0 as c3, 
        subq_0.c1 as c4, 
        subq_0.c0 as c5, 
        subq_0.c0 as c6, 
        subq_0.c0 as c7, 
        subq_0.c0 as c8, 
        subq_0.c0 as c9, 
        subq_0.c0 as c10, 
        subq_0.c1 as c11, 
        subq_0.c1 as c12
      from 
        (select  
              ref_0.xxxxxxxx as c0, 
              (select student_id2 from students)
                 as c1
            from 
              students3 as ref_0
                  inner join students as ref_1
                  on ((ref_1.student_id >
-- 1629382593
 ref_0.ttt) 
                      or ((1=1)))
                inner join students as ref_2
                on (((((1<>1)) 
                        and (ref_0.xxxxxxxx =
-- 1479214144
 ref_0.ttt)) 
                      or (ref_1.student_id3 |
-- 782183311
 ref_2.student_id2)) 
                    or ((1=1)))
            where (1=1)) as subq_0
      where ((select ttt from students3)
             &
-- 1065953055
 subq_0.c0) 
        or ((1<>1))) as subq_1
where (case when (1<>1) then (select student_id4 from students3)
         else (select student_id4 from students3)
         end
       <>
-- 1188054990
 subq_1.c11) 
  or ((1=1))