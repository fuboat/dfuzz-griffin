select  
  subq_1.c7 as c0, 
  subq_2.c0 as c1
from 
  (select  
          subq_0.c5 as c0, 
          case when EXISTS (
              select  
                  subq_0.c6 as c0
                from 
                  students3 as ref_2
                where ref_2.ttt !=
-- 806342248
 ref_2.xxxxxxxx) then (select student_id2 from students)
               else (select student_id2 from students)
               end
             as c1, 
          subq_0.c2 as c2, 
          subq_0.c1 as c3, 
          subq_0.c2 as c4, 
          subq_0.c7 as c5, 
          subq_0.c5 as c6, 
          subq_0.c4 as c7, 
          subq_0.c12 as c8, 
          subq_0.c5 as c9, 
          subq_0.c9 as c10, 
          subq_0.c9 as c11, 
          subq_0.c5 as c12, 
          subq_0.c6 as c13, 
          subq_0.c11 as c14, 
          subq_0.c11 as c15
        from 
          (select  
                ref_1.student_id2 as c0, 
                ref_1.student_id as c1, 
                ref_1.student_id as c2, 
                ref_1.student_id as c3, 
                ref_0.student_id4 as c4, 
                ref_1.student_id3 as c5, 
                (select xxxxxxxx from students3)
                   as c6, 
                ref_0.ttt as c7, 
                (select student_id from students)
                   as c8, 
                45 as c9, 
                34 as c10, 
                ref_1.student_id3 as c11, 
                ref_0.ttt as c12
              from 
                students3 as ref_0
                  left join students as ref_1
                  on (ref_0.ttt ||
-- 573697308
 ref_0.ttt)
              where ((1<>1)) 
                and (ref_1.student_id2 *
-- 1165173391
 ref_0.student_id4)) as subq_0
        where subq_0.c2 &
-- 374276593
 subq_0.c1) as subq_1
    left join (select  
          29 as c0
        from 
          students as ref_3
            inner join students3 as ref_4
            on ((ref_4.xxxxxxxx ^
-- 1942205959
 ref_4.ttt) 
                and (ref_4.ttt =
-- 1266302684
 ref_4.ttt))
        where ref_3.student_id3 is not NULL) as subq_2
    on (subq_1.c13 is NULL)
where subq_1.c0 !=
-- 1690072899
 coalesce((select ttt from students3)
      ,
    subq_1.c8)