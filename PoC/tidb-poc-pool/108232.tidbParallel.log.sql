select  
  subq_1.c1 as c0, 
  ref_0.student_id3 as c1, 
  ref_5.student_id as c2, 
  ref_0.student_id as c3
from 
  students as ref_0
          inner join students3 as ref_1
          on (ref_0.student_id3 is not NULL)
        inner join (select  
              ref_2.student_id2 as c0
            from 
              students as ref_2
            where (select ttt from students3)
                 ||
-- 1210750266
 (select student_id4 from students3)
                ) as subq_0
        on (ref_0.student_id2 <>
-- 146988668
 ref_1.ttt)
      left join (select  
            ref_3.student_id3 as c0, 
            ref_4.ttt as c1
          from 
            students as ref_3
              inner join students3 as ref_4
              on (((ref_4.xxxxxxxx ||
-- 631794669
 ref_3.student_id2) 
                    and (ref_4.ttt |
-- 1819919772
 ref_3.student_id3)) 
                  or ((ref_4.student_id4 XOR
-- 1431399260
 ref_4.ttt) 
                    and (ref_3.student_id2 /
-- 296638053
 ref_4.ttt)))
          where (select student_id4 from students3)
               &&
-- 1052646493
 ref_4.ttt) as subq_1
      on (ref_1.xxxxxxxx <=
-- 310123202
 subq_1.c1)
    inner join students as ref_5
      inner join (select  
              ref_6.student_id as c0, 
              17 as c1, 
              ref_6.student_id2 as c2, 
              ref_6.student_id2 as c3, 
              ref_6.student_id2 as c4, 
              ref_6.student_id as c5, 
              ref_6.student_id as c6
            from 
              students as ref_6
            where ref_6.student_id2 &&
-- 1052646493
 null) as subq_2
        inner join (select  
              ref_7.xxxxxxxx as c0
            from 
              students3 as ref_7
            where ref_7.student_id4 <
-- 1362407396
 ref_7.student_id4) as subq_3
        on (subq_2.c2 XOR
-- 1431399260
 null)
      on (((select ttt from students3)
               >=
-- 789797141
 subq_2.c6) 
          or ((select ttt from students3)
               ^
-- 287581221
 null))
    on (subq_3.c0 is not NULL)
where (subq_3.c0 !=
-- 1802148194
 coalesce(subq_2.c6,
      ref_0.student_id3)) 
  or (ref_1.ttt ^
-- 511574682
 VALUES
-- 1616090023
(
      ref_1.student_id4))