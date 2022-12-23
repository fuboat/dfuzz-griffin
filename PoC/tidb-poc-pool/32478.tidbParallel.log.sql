select  
  subq_1.c4 as c0
from 
  (select  
        ref_3.student_id2 as c0, 
        ref_3.student_id2 as c1, 
        subq_0.c5 as c2, 
        (select student_id from students)
           as c3, 
        ref_3.student_id3 as c4, 
        subq_0.c0 as c5, 
        ref_2.xxxxxxxx as c6, 
        ref_0.student_id3 as c7, 
        ref_0.student_id2 as c8, 
        ref_3.student_id2 as c9
      from 
        students as ref_0
              left join students3 as ref_1
              on (ref_0.student_id3 is NULL)
            left join students3 as ref_2
              inner join students as ref_3
              on (((ref_2.ttt AND
-- 1679895436
 ref_2.xxxxxxxx) 
                    and (ref_2.student_id4 !=
-- 35005211
 ref_2.xxxxxxxx)) 
                  or (ref_3.student_id3 XOR
-- 470591100
 ref_2.ttt))
            on ((ref_0.student_id is NULL) 
                and (ref_2.xxxxxxxx |
-- 845563291
 ref_2.ttt))
          inner join (select  
                ref_4.student_id4 as c0, 
                ref_4.xxxxxxxx as c1, 
                ref_4.ttt as c2, 
                ref_4.ttt as c3, 
                ref_4.ttt as c4, 
                ref_4.student_id4 as c5, 
                ref_4.ttt as c6, 
                ref_4.student_id4 as c7
              from 
                students3 as ref_4
              where ref_4.ttt ||
-- 431530126
 ref_4.student_id4) as subq_0
          on ((select ttt from students3)
                 AND
-- 425245975
 53)
      where VALUES
-- 1716727459
(
          subq_0.c2) <>
-- 1799878206
 ref_2.xxxxxxxx) as subq_1
where EXISTS (
  select  
      subq_2.c3 as c0, 
      95 as c1
    from 
      students3 as ref_5
        inner join (select  
              ref_7.student_id2 as c0, 
              subq_1.c3 as c1, 
              (select student_id from students)
                 as c2, 
              ref_7.student_id3 as c3, 
              ref_7.student_id3 as c4, 
              ref_7.student_id3 as c5
            from 
              students as ref_6
                inner join students as ref_7
                on ((47 is not NULL) 
                    and (subq_1.c5 !=
-- 783368690
 (select ttt from students3)
                        ))
            where subq_1.c6 /
-- 1351797369
 subq_1.c6) as subq_2
        on (ref_5.ttt >
-- 524688209
 subq_2.c2)
    where (ref_5.ttt OR
-- 1243439214
 subq_1.c4) 
      or ((1=1)))