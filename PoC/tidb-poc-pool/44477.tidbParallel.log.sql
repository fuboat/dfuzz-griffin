select  
  subq_0.c9 as c0, 
  subq_0.c8 as c1, 
  nullif(subq_0.c1,
    subq_0.c8) as c2
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_2.student_id3 as c1, 
        ref_5.ttt as c2, 
        case when ref_0.ttt &
-- 610515434
 (select student_id4 from students3)
               then ref_3.student_id else ref_3.student_id end
           as c3, 
        SHA2
-- 1453298941
(
          ref_5.xxxxxxxx,
          ref_4.student_id) as c4, 
        ref_2.student_id2 as c5, 
        ref_1.ttt as c6, 
        ref_3.student_id2 as c7, 
        case when EXISTS (
            select  
                ref_3.student_id3 as c0
              from 
                students3 as ref_6
              where EXISTS (
                select  
                    ref_4.student_id as c0, 
                    ref_6.xxxxxxxx as c1
                  from 
                    students as ref_7
                  where EXISTS (
                    select  
                        ref_6.ttt as c0, 
                        ref_1.xxxxxxxx as c1, 
                        ref_0.ttt as c2, 
                        60 as c3
                      from 
                        students as ref_8
                      where EXISTS (
                        select  
                            ref_0.ttt as c0, 
                            23 as c1, 
                            28 as c2, 
                            ref_9.student_id as c3, 
                            ref_5.ttt as c4, 
                            ref_5.ttt as c5, 
                            ref_3.student_id3 as c6, 
                            ref_4.student_id2 as c7, 
                            ref_5.ttt as c8, 
                            ref_3.student_id3 as c9, 
                            (select student_id from students)
                               as c10, 
                            ref_4.student_id2 as c11
                          from 
                            students as ref_9
                          where ref_8.student_id3 is not NULL)))) then ref_5.student_id4 else ref_5.student_id4 end
           as c8, 
        VALUES
-- 1261227241
(
          ref_5.xxxxxxxx) as c9
      from 
        students3 as ref_0
            right join students3 as ref_1
            on (ref_0.xxxxxxxx is NULL)
          right join students as ref_2
            inner join students as ref_3
              inner join students as ref_4
                right join students3 as ref_5
                on ((ref_4.student_id2 ^
-- 738393740
 ref_4.student_id) 
                    and ((1=1)))
              on (null ^
-- 1452888574
 ref_5.xxxxxxxx)
            on (ref_5.xxxxxxxx *
-- 350322227
 ref_5.xxxxxxxx)
          on (((select ttt from students3)
                   ^
-- 802205057
 ref_4.student_id3) 
              and (((null <=
-- 1665947468
 ref_0.ttt) 
                  and (ref_0.ttt is NULL)) 
                and (ref_0.ttt =
-- 1070575321
 ref_5.ttt)))
      where ref_1.student_id4 is not NULL) as subq_0
where subq_0.c2 ^
-- 452456682
 subq_0.c9