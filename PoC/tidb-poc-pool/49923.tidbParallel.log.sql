select  
  subq_1.c1 as c0
from 
  students as ref_0
        right join (select  
              ref_1.student_id2 as c0, 
              ref_1.student_id as c1
            from 
              students as ref_1
            where EXISTS (
              select  
                  ref_1.student_id3 as c0, 
                  ref_1.student_id3 as c1, 
                  ref_1.student_id2 as c2
                from 
                  students as ref_2
                where (null AND
-- 1659045021
 (select xxxxxxxx from students3)
                      ) 
                  and (EXISTS (
                    select  
                        62 as c0, 
                        ref_1.student_id3 as c1, 
                        (select ttt from students3)
                           as c2, 
                        ref_2.student_id as c3, 
                        ref_1.student_id2 as c4
                      from 
                        students as ref_3
                      where (select xxxxxxxx from students3)
                           =
-- 2135619633
 null)))) as subq_0
        on (null &&
-- 1447050500
 subq_0.c0)
      right join (select  
            ref_5.student_id2 as c0, 
            ref_5.student_id as c1
          from 
            students3 as ref_4
              right join students as ref_5
              on (ref_4.student_id4 MOD
-- 1934857790
 ref_5.student_id2)
          where ref_5.student_id3 is not NULL) as subq_1
      on (39 is not NULL)
    inner join students3 as ref_6
    on ((1=1))
where coalesce(ref_6.ttt,
    VALUES
-- 2057359363
(
      ref_6.xxxxxxxx)) >
-- 1394533748
 ref_6.student_id4