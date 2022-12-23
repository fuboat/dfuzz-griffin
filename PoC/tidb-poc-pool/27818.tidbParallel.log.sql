select  
  subq_2.c2 as c0, 
  subq_2.c2 as c1, 
  (select ttt from students3)
     as c2, 
  (select ttt from students3)
     as c3, 
  subq_2.c0 as c4, 
  subq_2.c2 as c5
from 
  (select  
        subq_1.c6 as c0, 
        subq_1.c4 as c1, 
        subq_0.c1 as c2, 
        subq_0.c1 as c3, 
        (select ttt from students3)
           as c4
      from 
        (select  
                ref_0.ttt as c0, 
                ref_0.ttt as c1
              from 
                students3 as ref_0
              where ref_0.ttt <
-- 69881925
 ref_0.ttt) as subq_0
          right join (select  
                (select student_id4 from students3)
                   as c0, 
                (select xxxxxxxx from students3)
                   as c1, 
                ref_1.student_id2 as c2, 
                ref_1.student_id3 as c3, 
                ref_1.student_id as c4, 
                ref_1.student_id3 as c5, 
                ref_1.student_id2 as c6, 
                ref_1.student_id as c7, 
                ref_1.student_id2 as c8, 
                ref_1.student_id3 as c9, 
                ref_1.student_id as c10, 
                ref_1.student_id2 as c11
              from 
                students as ref_1
              where ((select ttt from students3)
                     XOR
-- 1145028862
 (select ttt from students3)
                    ) 
                and (null &
-- 1906316796
 (select xxxxxxxx from students3)
                    )) as subq_1
          on ((1=1))
      where subq_1.c2 AND
-- 765094487
 subq_1.c1) as subq_2
where coalesce((select xxxxxxxx from students3)
      ,
    coalesce((select xxxxxxxx from students3)
        ,
      VALUES
-- 2108606886
(
        subq_2.c0))) MOD
-- 153831584
 subq_2.c3