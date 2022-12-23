select  
  7 as c0
from 
  (select  
        (select student_id3 from students)
           as c0, 
        subq_0.c0 as c1, 
        (select student_id from students)
           as c2, 
        subq_0.c0 as c3, 
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                ref_4.ttt as c1, 
                ref_4.ttt as c2, 
                subq_0.c0 as c3, 
                subq_0.c0 as c4, 
                subq_0.c0 as c5, 
                ref_4.student_id4 as c6, 
                96 as c7, 
                ref_4.student_id4 as c8, 
                subq_0.c0 as c9, 
                subq_0.c0 as c10, 
                subq_0.c0 as c11, 
                39 as c12
              from 
                students3 as ref_4
              where (1<>1)) then (select student_id3 from students)
             else (select student_id3 from students)
             end
           as c4, 
        subq_0.c0 as c5, 
        subq_0.c0 as c6, 
        subq_0.c0 as c7, 
        subq_0.c0 as c8
      from 
        (select  
              (select student_id2 from students)
                 as c0
            from 
              students as ref_0
                  inner join students3 as ref_1
                  on (ref_1.xxxxxxxx >=
-- 1295807322
 ref_1.xxxxxxxx)
                right join students as ref_2
                  inner join students3 as ref_3
                  on (ref_2.student_id3 = ref_3.student_id4 )
                on (((ref_3.ttt /
-- 1699737432
 ref_3.ttt) 
                      and ((1=1))) 
                    and (ref_1.xxxxxxxx /
-- 527576728
 ref_1.student_id4))
            where (ref_0.student_id2 %
-- 2064440178
 91) 
              or ((1=1))) as subq_0
      where EXISTS (
        select  
            subq_0.c0 as c0, 
            subq_0.c0 as c1, 
            ref_5.student_id3 as c2
          from 
            students as ref_5
          where (null XOR
-- 2133768975
 (select xxxxxxxx from students3)
                ) 
            and (subq_0.c0 is NULL))) as subq_1
where (select ttt from students3)
     ^
-- 802793459
 subq_1.c6