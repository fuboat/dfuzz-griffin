select  
  subq_0.c4 as c0, 
  subq_1.c0 as c1, 
  subq_1.c3 as c2, 
  (select student_id2 from students)
     as c3, 
  subq_1.c3 as c4, 
  subq_0.c8 as c5, 
  subq_0.c1 as c6
from 
  (select  
          90 as c0, 
          ref_2.ttt as c1, 
          ref_1.xxxxxxxx as c2, 
          ref_3.xxxxxxxx as c3, 
          65 as c4, 
          ref_0.student_id2 as c5, 
          ref_3.xxxxxxxx as c6, 
          ref_1.ttt as c7, 
          ref_2.student_id4 as c8, 
          (select xxxxxxxx from students3)
             as c9, 
          ref_2.student_id4 as c10, 
          ref_0.student_id as c11, 
          ref_2.ttt as c12, 
          ref_0.student_id2 as c13, 
          ref_1.student_id4 as c14
        from 
          students as ref_0
            inner join students3 as ref_1
              right join students3 as ref_2
                left join students3 as ref_3
                on ((1=1))
              on (ref_1.ttt *
-- 1454685298
 ref_1.student_id4)
            on ((1<>1))
        where (select xxxxxxxx from students3)
             LIKE
-- 1488677146
 ref_0.student_id2) as subq_0
    right join (select  
          ref_5.student_id2 as c0, 
          ref_4.student_id3 as c1, 
          36 as c2, 
          ref_5.student_id as c3
        from 
          students as ref_4
            right join students as ref_5
            on (((1=1)) 
                and (null OR
-- 446967900
 ref_5.student_id))
        where (1<>1)) as subq_1
    on (EXISTS (
        select distinct 
            subq_0.c8 as c0, 
            ref_6.student_id3 as c1, 
            subq_0.c8 as c2, 
            subq_1.c2 as c3, 
            subq_1.c0 as c4, 
            ref_6.student_id3 as c5, 
            ref_6.student_id3 as c6, 
            subq_0.c4 as c7, 
            ref_6.student_id2 as c8, 
            subq_0.c6 as c9, 
            subq_1.c2 as c10, 
            subq_0.c14 as c11, 
            subq_0.c13 as c12, 
            75 as c13, 
            subq_1.c1 as c14, 
            95 as c15
          from 
            students as ref_6
          where (1=1)))
where case when subq_0.c9 /
-- 1633328956
 SHA
-- 2107936733
(
        subq_0.c2) then VALUES
-- 392119865
(
      subq_0.c12) else VALUES
-- 392119865
(
      subq_0.c12) end
     >
-- 353095589
 subq_0.c13