select  
  subq_2.c10 as c0, 
  subq_1.c1 as c1, 
  subq_0.c2 as c2, 
  subq_2.c7 as c3, 
  subq_2.c3 as c4
from 
  (select  
              ref_0.xxxxxxxx as c0, 
              ref_0.student_id4 as c1, 
              ref_0.student_id4 as c2, 
              ref_0.xxxxxxxx as c3, 
              ref_0.student_id4 as c4, 
              ref_0.student_id4 as c5, 
              ref_0.ttt as c6, 
              ref_0.student_id4 as c7, 
              ref_0.ttt as c8
            from 
              students3 as ref_0
            where ref_0.xxxxxxxx <
-- 966482116
 ref_0.ttt) as subq_0
        right join (select  
              ref_2.ttt as c0, 
              ref_2.xxxxxxxx as c1, 
              ref_2.ttt as c2
            from 
              students as ref_1
                inner join students3 as ref_2
                on ((1=1))
            where ref_2.xxxxxxxx OR
-- 1944378903
 ref_2.xxxxxxxx) as subq_1
        on ((1<>1))
      right join (select  
            ref_5.xxxxxxxx as c0, 
            ref_5.xxxxxxxx as c1, 
            42 as c2, 
            ref_5.student_id4 as c3, 
            ref_5.xxxxxxxx as c4, 
            ref_6.student_id3 as c5, 
            ref_3.student_id3 as c6, 
            ref_5.xxxxxxxx as c7, 
            ref_3.student_id3 as c8, 
            ref_3.student_id2 as c9, 
            ref_3.student_id2 as c10
          from 
            students as ref_3
              inner join students3 as ref_4
                inner join students3 as ref_5
                  inner join students as ref_6
                  on (ref_5.xxxxxxxx <
-- 2076532804
 ref_5.xxxxxxxx)
                on (ref_4.student_id4 *
-- 544840575
 ref_5.ttt)
              on (ref_3.student_id = ref_6.student_id )
          where ((ref_4.xxxxxxxx is not NULL) 
              and (((ref_4.xxxxxxxx is NULL) 
                  and ((1<>1))) 
                or ((ref_5.xxxxxxxx /
-- 2017572725
 ref_5.ttt) 
                  or ((1<>1))))) 
            or ((56 is NULL) 
              or ((1=1)))) as subq_2
      on (((subq_1.c0 is NULL) 
            or (subq_0.c0 >=
-- 1998586652
 subq_2.c4)) 
          or ((subq_2.c2 XOR
-- 1869050415
 subq_0.c7) 
            and (subq_1.c0 is NULL)))
    right join students3 as ref_7
    on (subq_0.c7 <
-- 273683402
 VALUES
-- 533235093
(
          subq_1.c1))
where ref_7.student_id4 >=
-- 37100227
 subq_1.c2