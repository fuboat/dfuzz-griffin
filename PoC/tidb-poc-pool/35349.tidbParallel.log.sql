select  
  subq_0.c2 as c0, 
  ref_0.student_id as c1
from 
  students as ref_0
        inner join students as ref_1
        on (ref_1.student_id2 <>
-- 2097962404
 null)
      left join (select  
            ref_2.student_id2 as c0, 
            (select student_id2 from students)
               as c1, 
            ref_3.student_id4 as c2, 
            ref_3.ttt as c3, 
            (select student_id4 from students3)
               as c4
          from 
            students as ref_2
              inner join students3 as ref_3
              on ((1=1))
          where ref_3.ttt <
-- 948093345
 ref_3.xxxxxxxx) as subq_0
      on ((null MOD
-- 1857276549
 ref_1.student_id) 
          and ((1<>1)))
    right join (select  
          ref_5.student_id2 as c0, 
          ref_5.student_id2 as c1, 
          ref_5.student_id3 as c2, 
          ref_4.ttt as c3
        from 
          students3 as ref_4
            inner join students as ref_5
            on (ref_4.xxxxxxxx OR
-- 1712266541
 ref_4.xxxxxxxx)
        where ref_4.xxxxxxxx !=
-- 832630793
 ref_4.ttt) as subq_1
    on (VALUES
-- 1574208074
(
          ref_1.student_id2) %
-- 1770016228
 subq_0.c4)
where (case when (1<>1) then ref_1.student_id else ref_1.student_id end
       =
-- 55339813
 subq_1.c3) 
  and ((((subq_1.c3 &
-- 865543722
 ref_0.student_id3) 
        or (ref_0.student_id is NULL)) 
      or (((subq_0.c0 <=
-- 700859594
 ref_0.student_id3) 
          and (null XOR
-- 772232728
 (select xxxxxxxx from students3)
              )) 
        or (nullif(null,
            null) !=
-- 1653434197
 null))) 
    or (ref_1.student_id3 <
-- 2006794608
 case when EXISTS (
          select  
              subq_1.c1 as c0, 
              ref_0.student_id as c1
            from 
              students as ref_6
            where EXISTS (
              select  
                  ref_6.student_id2 as c0
                from 
                  students3 as ref_7
                where subq_0.c1 is NULL)) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ))