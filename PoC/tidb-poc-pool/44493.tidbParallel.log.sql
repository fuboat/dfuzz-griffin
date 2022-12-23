select  
  subq_0.c12 as c0
from 
  (select  
        ref_4.student_id as c0, 
        90 as c1, 
        ref_0.ttt as c2, 
        ref_0.student_id4 as c3, 
        ref_1.student_id4 as c4, 
        ref_1.ttt as c5, 
        ref_4.student_id2 as c6, 
        (select student_id3 from students)
           as c7, 
        ref_2.xxxxxxxx as c8, 
        ref_1.student_id4 as c9, 
        ref_0.student_id4 as c10, 
        ref_1.xxxxxxxx as c11, 
        ref_1.ttt as c12, 
        ref_4.student_id2 as c13, 
        ref_0.xxxxxxxx as c14, 
        ref_1.xxxxxxxx as c15, 
        ref_2.xxxxxxxx as c16, 
        ref_4.student_id3 as c17, 
        ref_2.ttt as c18, 
        40 as c19
      from 
        students3 as ref_0
          right join students3 as ref_1
              right join students3 as ref_2
              on (EXISTS (
                  select  
                      ref_1.xxxxxxxx as c0, 
                      ref_2.student_id4 as c1, 
                      ref_2.xxxxxxxx as c2
                    from 
                      students as ref_3
                    where (select xxxxxxxx from students3)
                         |
-- 522381444
 ref_3.student_id))
            right join students as ref_4
            on ((select student_id4 from students3)
                   AND
-- 1627330987
 ref_4.student_id)
          on (ref_4.student_id |
-- 2112158699
 ref_0.ttt)
      where ref_2.xxxxxxxx is not NULL) as subq_0
where (VALUES
-- 921093036
(
      subq_0.c16) <>
-- 2025904966
 coalesce(subq_0.c18,
      subq_0.c18)) 
  or (((subq_0.c11 &
-- 1504369092
 subq_0.c1) 
      or (EXISTS (
        select  
            subq_0.c10 as c0, 
            ref_5.xxxxxxxx as c1
          from 
            students3 as ref_5
          where (subq_0.c0 &
-- 597948466
 ref_5.xxxxxxxx) 
            and (subq_0.c9 ||
-- 1550075151
 subq_0.c15)))) 
    and (subq_0.c18 |
-- 130720490
 subq_0.c0))