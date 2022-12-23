select  
  subq_1.c0 as c0, 
  ref_5.student_id2 as c1, 
  ref_6.student_id3 as c2, 
  ref_2.student_id4 as c3, 
  81 as c4, 
  (select student_id3 from students)
     as c5, 
  subq_0.c3 as c6
from 
  (select  
            ref_0.xxxxxxxx as c0, 
            ref_0.xxxxxxxx as c1, 
            ref_0.student_id4 as c2, 
            ref_0.ttt as c3, 
            ref_0.student_id4 as c4
          from 
            students3 as ref_0
          where ref_0.ttt <>
-- 1498003476
 ref_0.xxxxxxxx) as subq_0
      inner join (select  
              ref_1.student_id3 as c0, 
              ref_1.student_id3 as c1, 
              ref_1.student_id2 as c2, 
              ref_1.student_id as c3
            from 
              students as ref_1
            where ref_1.student_id AND
-- 1563731245
 ref_1.student_id2) as subq_1
        inner join students3 as ref_2
        on (subq_1.c2 = ref_2.student_id4 )
      on ((1=1))
    inner join students3 as ref_3
        right join (select  
                ref_4.ttt as c0, 
                ref_4.ttt as c1, 
                ref_4.xxxxxxxx as c2, 
                ref_4.xxxxxxxx as c3
              from 
                students3 as ref_4
              where ref_4.xxxxxxxx is not NULL) as subq_2
          left join students as ref_5
            right join students as ref_6
            on ((((select ttt from students3)
                       <=
-- 225040072
 (select ttt from students3)
                      ) 
                  or ((null /
-- 1053713271
 (select ttt from students3)
                        ) 
                    and ((select student_id4 from students3)
                         /
-- 1410151948
 (select xxxxxxxx from students3)
                        ))) 
                and (ref_6.student_id3 >
-- 789797141
 ref_6.student_id3))
          on ((subq_2.c2 |
-- 43768504
 ref_6.student_id3) 
              and (subq_2.c0 |
-- 1098809452
 subq_2.c0))
        on (ref_3.ttt is NULL)
      left join students as ref_7
      on (subq_2.c3 <
-- 176476224
 VALUES
-- 1774706704
(
            subq_2.c0))
    on (ref_7.student_id3 |
-- 277944539
 subq_2.c3)
where EXISTS (
  select  
      subq_0.c3 as c0
    from 
      students as ref_8
    where ((ref_2.xxxxxxxx AND
-- 487609464
 subq_2.c0) 
        or ((1=1))) 
      or (ref_8.student_id2 OR
-- 433142383
 subq_2.c2))