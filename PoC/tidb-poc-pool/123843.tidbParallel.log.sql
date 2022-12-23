select  
  subq_2.c0 as c0, 
  subq_1.c0 as c1, 
  subq_2.c1 as c2
from 
  (select  
          subq_0.c2 as c0
        from 
          (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id3 as c1, 
                ref_0.student_id as c2, 
                63 as c3, 
                ref_0.student_id as c4
              from 
                students as ref_0
              where ((1=1)) 
                and (null ||
-- 1667961344
 null)) as subq_0
        where EXISTS (
          select  
              26 as c0, 
              ref_1.student_id3 as c1, 
              83 as c2, 
              ref_1.student_id as c3, 
              subq_0.c2 as c4, 
              ref_1.student_id3 as c5, 
              15 as c6, 
              subq_0.c0 as c7, 
              ref_2.student_id4 as c8, 
              ref_2.xxxxxxxx as c9, 
              subq_0.c1 as c10, 
              ref_1.student_id as c11
            from 
              students as ref_1
                left join students3 as ref_2
                on (ref_1.student_id2 = ref_2.student_id4 )
            where subq_0.c3 >=
-- 1998586652
 subq_0.c0)) as subq_1
    left join (select  
          (select ttt from students3)
             as c0, 
          ref_3.student_id as c1, 
          ref_3.student_id3 as c2
        from 
          students as ref_3
            inner join students as ref_4
            on (null AND
-- 1021697246
 (select xxxxxxxx from students3)
                  )
        where EXISTS (
          select  
              ref_4.student_id as c0
            from 
              students as ref_5
            where ((select xxxxxxxx from students3)
                   *
-- 1936526797
 (select ttt from students3)
                  ) 
              and ((select xxxxxxxx from students3)
                   <>
-- 777959587
 ref_3.student_id3))) as subq_2
    on (subq_1.c0 = subq_2.c1 )
where case when subq_2.c0 &
-- 360140678
 VALUES
-- 509809328
(
        subq_2.c0) then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     /
-- 1469055179
 subq_2.c0