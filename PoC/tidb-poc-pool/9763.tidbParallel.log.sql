select  
  coalesce(subq_1.c5,
    80) as c0, 
  subq_0.c14 as c1
from 
  (select  
          ref_3.xxxxxxxx as c0, 
          ref_4.student_id3 as c1, 
          ref_1.student_id as c2, 
          ref_1.student_id3 as c3, 
          ref_4.student_id2 as c4, 
          ref_4.student_id2 as c5, 
          ref_2.student_id2 as c6, 
          (select student_id4 from students3)
             as c7, 
          ref_3.xxxxxxxx as c8, 
          ref_2.student_id3 as c9, 
          ref_1.student_id2 as c10, 
          ref_0.student_id2 as c11, 
          ref_0.student_id2 as c12, 
          ref_2.student_id as c13, 
          ref_0.student_id as c14, 
          ref_4.student_id2 as c15, 
          decode
-- 581344939
(
            ref_3.xxxxxxxx,
            ref_3.xxxxxxxx) as c16
        from 
          students as ref_0
                  right join students as ref_1
                  on (ref_1.student_id &
-- 1759123913
 ref_1.student_id)
                left join students as ref_2
                on (ref_0.student_id is not NULL)
              inner join students3 as ref_3
              on (ref_3.xxxxxxxx =
-- 777966854
 ref_0.student_id)
            inner join students as ref_4
            on ((1<>1))
        where ref_3.xxxxxxxx <=
-- 764308144
 ref_3.ttt) as subq_0
    right join (select  
          ref_5.student_id4 as c0, 
          ref_5.ttt as c1, 
          ref_5.student_id4 as c2, 
          ref_5.student_id4 as c3, 
          ref_5.xxxxxxxx as c4, 
          (select student_id2 from students)
             as c5, 
          ref_5.student_id4 as c6, 
          ref_5.student_id4 as c7, 
          ref_5.student_id4 as c8
        from 
          students3 as ref_5
        where null <>
-- 1099994413
 case when ref_5.ttt |
-- 169377985
 ref_5.student_id4 then ref_5.ttt else ref_5.ttt end
            ) as subq_1
    on ((subq_0.c4 ^
-- 1676431362
 subq_0.c16) 
        or (subq_1.c1 <=
-- 737131575
 subq_0.c15))
where subq_0.c14 MOD
-- 2001625606
 case when subq_1.c1 >=
-- 686215406
 (select ttt from students3)
         then VALUES
-- 90397541
(
      subq_0.c11) else VALUES
-- 90397541
(
      subq_0.c11) end
    