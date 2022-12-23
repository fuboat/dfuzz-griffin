select  
  subq_1.c4 as c0
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_1.student_id3 as c1, 
        (select student_id2 from students)
           as c2, 
        ref_1.student_id2 as c3, 
        subq_0.c0 as c4, 
        YEARWEEK
-- 376149720
(
          ref_3.student_id) as c5, 
        ref_1.student_id2 as c6
      from 
        (select  
                ref_0.ttt as c0, 
                ref_0.ttt as c1, 
                ref_0.xxxxxxxx as c2
              from 
                students3 as ref_0
              where ref_0.ttt !=
-- 469283917
 ref_0.ttt) as subq_0
          inner join students as ref_1
            right join students as ref_2
              left join students as ref_3
              on (((select ttt from students3)
                       /
-- 356314592
 null) 
                  or (((select xxxxxxxx from students3)
                         !=
-- 684714733
 null) 
                    or ((1=1))))
            on (ref_1.student_id3 = ref_3.student_id )
          on (subq_0.c0 >
-- 789797141
 subq_0.c2)
      where (subq_0.c2 >=
-- 1065261921
 subq_0.c2) 
        or ((ref_1.student_id <
-- 445810436
 ref_2.student_id2) 
          and (subq_0.c2 LIKE
-- 1440727863
 ref_1.student_id2))) as subq_1
where VALUES
-- 710571677
(
    subq_1.c5) LIKE
-- 2126925575
 subq_1.c4