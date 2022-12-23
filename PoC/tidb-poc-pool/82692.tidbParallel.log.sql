select  
  subq_0.c11 as c0, 
  subq_1.c2 as c1, 
  subq_0.c15 as c2, 
  subq_1.c2 as c3, 
  subq_1.c2 as c4, 
  subq_2.c1 as c5, 
  subq_1.c3 as c6, 
  subq_1.c2 as c7, 
  subq_1.c3 as c8, 
  subq_1.c4 as c9, 
  UUID_TO_BIN
-- 21363101
(
    null,
    (select student_id from students)
      ) as c10
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_2.ttt as c1, 
          ref_2.student_id4 as c2, 
          ref_1.xxxxxxxx as c3, 
          ref_0.xxxxxxxx as c4, 
          ref_0.student_id4 as c5, 
          ref_2.xxxxxxxx as c6, 
          ref_0.student_id4 as c7, 
          ref_2.student_id4 as c8, 
          ref_2.student_id4 as c9, 
          (select ttt from students3)
             as c10, 
          (select student_id2 from students)
             as c11, 
          ref_1.xxxxxxxx as c12, 
          ref_2.student_id4 as c13, 
          ref_2.student_id4 as c14, 
          ref_0.student_id4 as c15, 
          39 as c16, 
          ref_1.xxxxxxxx as c17
        from 
          students3 as ref_0
              inner join students3 as ref_1
              on (ref_0.xxxxxxxx *
-- 155324914
 ref_0.student_id4)
            left join students3 as ref_2
            on ((1=1))
        where (1=1)) as subq_0
    right join (select  
            ref_3.student_id4 as c0, 
            ref_3.ttt as c1, 
            ref_3.student_id4 as c2, 
            ref_3.student_id4 as c3, 
            ref_3.xxxxxxxx as c4
          from 
            students3 as ref_3
          where ref_3.xxxxxxxx MOD
-- 1665204916
 ref_3.student_id4) as subq_1
      right join (select  
            ref_5.ttt as c0, 
            ref_5.student_id4 as c1, 
            ref_5.student_id4 as c2
          from 
            students as ref_4
              inner join students3 as ref_5
              on ((1<>1))
          where (1=1)) as subq_2
      on ((subq_1.c2 >=
-- 501772890
 null) 
          or (null LIKE
-- 12895151
 subq_1.c1))
    on (subq_0.c3 >
-- 2118421993
 subq_2.c0)
where subq_0.c6 OR
-- 530498338
 VALUES
-- 1778818446
(
    subq_1.c2)