select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  subq_0.c0 as c4
from 
  (select  
          ref_3.ttt as c0
        from 
          students as ref_0
              inner join students3 as ref_1
                inner join students as ref_2
                on ((1=1))
              on (ref_1.xxxxxxxx /
-- 1432114613
 ref_1.xxxxxxxx)
            left join students3 as ref_3
            on (ref_2.student_id2 = ref_3.student_id4 )
        where ref_3.student_id4 MOD
-- 337453826
 ref_1.xxxxxxxx) as subq_0
    left join (select  
              ref_4.student_id as c0
            from 
              students as ref_4
            where (1=1)) as subq_1
        left join students3 as ref_5
        on (((1<>1)) 
            or (ref_5.ttt &
-- 1998898814
 ref_5.student_id4))
      left join (select  
            ref_6.student_id4 as c0, 
            ref_6.ttt as c1, 
            ref_6.xxxxxxxx as c2, 
            ref_6.ttt as c3, 
            ref_6.xxxxxxxx as c4, 
            ref_6.ttt as c5, 
            ref_6.student_id4 as c6, 
            ref_6.ttt as c7, 
            ref_6.student_id4 as c8
          from 
            students3 as ref_6
          where (ref_6.student_id4 XOR
-- 309198987
 ref_6.ttt) 
            and (((1=1)) 
              or (ref_6.student_id4 =
-- 476667372
 (select student_id from students)
                  ))) as subq_2
      on (subq_2.c0 is not NULL)
    on (VALUES
-- 1594643385
(
          subq_2.c7) *
-- 1409959708
 subq_2.c4)
where subq_1.c0 is not NULL