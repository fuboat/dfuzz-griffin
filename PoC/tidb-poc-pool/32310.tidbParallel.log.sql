select  
  subq_0.c6 as c0, 
  case when subq_0.c1 |
-- 333582338
 subq_0.c15 then case when subq_0.c5 &&
-- 269455306
 subq_0.c5 then subq_0.c1 else subq_0.c1 end
       else case when subq_0.c5 &&
-- 269455306
 subq_0.c5 then subq_0.c1 else subq_0.c1 end
       end
     as c1, 
  least
-- 480733465
(
    subq_0.c1,
    subq_0.c15) as c2, 
  subq_0.c6 as c3, 
  subq_0.c15 as c4, 
  subq_0.c10 as c5, 
  subq_0.c9 as c6
from 
  (select  
        (select student_id4 from students3)
           as c0, 
        ref_0.ttt as c1, 
        88 as c2, 
        ref_1.student_id3 as c3, 
        (select student_id from students)
           as c4, 
        ref_0.xxxxxxxx as c5, 
        ref_1.student_id2 as c6, 
        ref_1.student_id3 as c7, 
        ref_0.xxxxxxxx as c8, 
        ref_1.student_id as c9, 
        ref_1.student_id2 as c10, 
        ref_0.student_id4 as c11, 
        VALUES
-- 1777322269
(
          ref_0.ttt) as c12, 
        ref_0.ttt as c13, 
        ref_0.ttt as c14, 
        ref_0.xxxxxxxx as c15
      from 
        students3 as ref_0
          right join students as ref_1
          on (ref_0.xxxxxxxx !=
-- 1315634022
 ref_0.xxxxxxxx)
      where (((EXISTS (
              select  
                  ref_2.student_id as c0, 
                  61 as c1, 
                  ref_0.student_id4 as c2, 
                  ref_0.xxxxxxxx as c3, 
                  ref_2.student_id as c4, 
                  ref_2.student_id3 as c5, 
                  ref_1.student_id as c6, 
                  ref_2.student_id as c7, 
                  (select student_id from students)
                     as c8, 
                  ref_2.student_id as c9
                from 
                  students as ref_2
                where ref_0.xxxxxxxx ||
-- 1941727088
 ref_0.xxxxxxxx)) 
            and (ref_0.ttt is NULL)) 
          or (ref_0.xxxxxxxx OR
-- 1051858969
 ref_0.ttt)) 
        or (ref_0.student_id4 =
-- 846811127
 ref_0.xxxxxxxx)) as subq_0
where (subq_0.c11 %
-- 1973594324
 subq_0.c1) 
  or ((EXISTS (
      select  
          subq_0.c5 as c0, 
          ref_4.student_id as c1, 
          ref_4.student_id2 as c2, 
          ref_3.student_id as c3, 
          ref_4.student_id3 as c4, 
          subq_0.c0 as c5, 
          subq_0.c12 as c6
        from 
          students as ref_3
            left join students as ref_4
            on (subq_0.c12 &
-- 1749698586
 subq_0.c0)
        where (1=1))) 
    and ((subq_0.c14 &
-- 1585990364
 null) 
      and (((select xxxxxxxx from students3)
             *
-- 2142757034
 subq_0.c3) 
        or (((select ttt from students3)
               &
-- 1585990364
 subq_0.c12) 
          and (subq_0.c1 AND
-- 1775473788
 subq_0.c14)))))