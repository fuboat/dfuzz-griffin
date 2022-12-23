select  
  subq_0.c1 as c0, 
  ref_3.student_id as c1
from 
  (select  
          case when ref_1.ttt %
-- 977987422
 ref_2.ttt then ref_2.student_id4 else ref_2.student_id4 end
             as c0, 
          ref_0.student_id3 as c1, 
          case when (ref_1.student_id4 is NULL) 
              or (ref_2.xxxxxxxx |
-- 1231974323
 ref_0.student_id) then ref_1.ttt else ref_1.ttt end
             as c2, 
          (select xxxxxxxx from students3)
             as c3
        from 
          students as ref_0
              inner join students3 as ref_1
              on ((ref_1.ttt LIKE
-- 527271028
 ref_0.student_id2) 
                  and ((1=1)))
            left join students3 as ref_2
            on ((ref_0.student_id3 is not NULL) 
                or (ref_1.ttt is not NULL))
        where (1=1)) as subq_0
    right join students as ref_3
    on (subq_0.c3 ^
-- 413511965
 subq_0.c0)
where nullif(VALUES
-- 833263497
(
      ref_3.student_id),
    FIELD
-- 1677085507
(
      subq_0.c0,
      subq_0.c3)) >=
-- 533484833
 subq_0.c3