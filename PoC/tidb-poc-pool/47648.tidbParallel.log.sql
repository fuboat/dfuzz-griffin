select  
  subq_1.c8 as c0, 
  subq_0.c0 as c1
from 
  (select  
          ref_1.ttt as c0, 
          ref_2.ttt as c1, 
          (select student_id4 from students3)
             as c2, 
          coalesce((select student_id4 from students3)
              ,
            ref_2.student_id4) as c3
        from 
          students as ref_0
            right join students3 as ref_1
              inner join students3 as ref_2
              on (ref_1.ttt = ref_2.ttt )
            on ((1<>1))
        where ref_1.student_id4 is not NULL) as subq_0
    right join (select  
          ref_3.xxxxxxxx as c0, 
          ref_5.xxxxxxxx as c1, 
          ref_5.student_id4 as c2, 
          VALUES
-- 950470273
(
            ref_4.student_id) as c3, 
          ref_4.student_id as c4, 
          ref_4.student_id as c5, 
          ref_6.ttt as c6, 
          ref_6.student_id4 as c7, 
          ref_4.student_id3 as c8, 
          ref_4.student_id as c9, 
          ref_4.student_id3 as c10, 
          ref_5.ttt as c11, 
          (select student_id4 from students3)
             as c12, 
          ref_3.student_id4 as c13, 
          ref_4.student_id as c14
        from 
          students3 as ref_3
            inner join students as ref_4
              right join students3 as ref_5
                left join students3 as ref_6
                on (ref_5.xxxxxxxx = ref_6.xxxxxxxx )
              on (((1<>1)) 
                  and (ref_4.student_id2 ||
-- 113521870
 ref_5.ttt))
            on ((ref_5.student_id4 is NULL) 
                or (ref_5.ttt ^
-- 376632343
 ref_6.xxxxxxxx))
        where (1=1)) as subq_1
    on (subq_1.c0 <=
-- 1763476884
 subq_1.c3)
where subq_0.c2 %
-- 379783181
 subq_1.c14