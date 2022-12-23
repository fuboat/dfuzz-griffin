select  
  subq_1.c2 as c0, 
  subq_1.c2 as c1, 
  subq_1.c1 as c2, 
  subq_1.c1 as c3, 
  subq_1.c0 as c4, 
  subq_1.c0 as c5, 
  subq_1.c2 as c6
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_0.ttt as c1, 
        ref_0.xxxxxxxx as c2
      from 
        students3 as ref_0
          left join (select  
                ref_1.student_id as c0, 
                ref_2.ttt as c1
              from 
                students as ref_1
                  right join students3 as ref_2
                  on (ref_1.student_id3 *
-- 2006794608
 ref_1.student_id2)
              where 8 LIKE
-- 419186726
 ref_2.ttt) as subq_0
          on (ref_0.student_id4 !=
-- 114928237
 (select ttt from students3)
                )
      where nullif(subq_0.c0,
          VALUES
-- 2028091955
(
            subq_0.c0)) /
-- 160370627
 subq_0.c0) as subq_1
where EXISTS (
  select  
      subq_2.c7 as c0, 
      subq_2.c6 as c1, 
      subq_1.c0 as c2
    from 
      (select  
            ref_3.student_id2 as c0, 
            (select xxxxxxxx from students3)
               as c1, 
            subq_1.c2 as c2, 
            subq_1.c1 as c3, 
            subq_1.c1 as c4, 
            ref_3.student_id2 as c5, 
            31 as c6, 
            ref_3.student_id2 as c7, 
            subq_1.c2 as c8, 
            ref_3.student_id as c9, 
            subq_1.c0 as c10, 
            ref_3.student_id3 as c11, 
            68 as c12
          from 
            students as ref_3
          where ((1<>1)) 
            and ((subq_1.c0 <>
-- 716909182
 subq_1.c1) 
              and (subq_1.c0 >
-- 1587504579
 ref_3.student_id3))) as subq_2
    where subq_2.c4 >=
-- 1021995857
 subq_1.c1)