select  
  ref_1.student_id2 as c0, 
  subq_0.c0 as c1
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.student_id4 as c1, 
          ref_0.ttt as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.xxxxxxxx as c4, 
          ref_0.student_id4 as c5
        from 
          students3 as ref_0
        where ref_0.ttt =
-- 888906197
 ref_0.xxxxxxxx) as subq_0
    inner join students as ref_1
      right join (select  
            ref_2.student_id4 as c0, 
            ref_3.ttt as c1, 
            69 as c2, 
            ref_4.xxxxxxxx as c3, 
            ref_2.student_id4 as c4, 
            ref_2.xxxxxxxx as c5, 
            ref_4.student_id4 as c6, 
            ref_2.xxxxxxxx as c7, 
            ref_4.xxxxxxxx as c8, 
            ref_2.ttt as c9, 
            ref_3.xxxxxxxx as c10, 
            ref_2.student_id4 as c11, 
            ref_4.ttt as c12, 
            ref_2.ttt as c13, 
            ref_4.student_id4 as c14
          from 
            students3 as ref_2
              right join students3 as ref_3
                right join students3 as ref_4
                on (ref_4.xxxxxxxx is NULL)
              on ((((1=1)) 
                    and (ref_2.student_id4 *
-- 1108400044
 ref_3.xxxxxxxx)) 
                  and ((select xxxxxxxx from students3)
                       ^
-- 1320235362
 ref_4.ttt))
          where EXISTS (
            select  
                ref_5.xxxxxxxx as c0, 
                ref_2.student_id4 as c1
              from 
                students3 as ref_5
              where (ref_2.student_id4 ^
-- 133164871
 ref_2.xxxxxxxx) 
                or (ref_4.xxxxxxxx is NULL))) as subq_1
      on (subq_1.c10 /
-- 2002144529
 case when subq_1.c13 <
-- 1498664542
 subq_1.c3 then subq_1.c12 else subq_1.c12 end
            )
    on ((1=1))
where ((EXISTS (
      select  
          (select xxxxxxxx from students3)
             as c0, 
          ref_7.xxxxxxxx as c1, 
          subq_0.c0 as c2, 
          subq_1.c0 as c3
        from 
          students as ref_6
            right join students3 as ref_7
            on (((select student_id4 from students3)
                     |
-- 65934396
 subq_1.c1) 
                or (ref_6.student_id3 AND
-- 1842734373
 ref_1.student_id3))
        where subq_0.c0 !=
-- 195958573
 subq_0.c4)) 
    or ((1<>1))) 
  and (JSON_ARRAY
-- 1320255076
(
      subq_1.c9,
      (select xxxxxxxx from students3)
        ) *
-- 1108400044
 VALUES
-- 1275803427
(
      subq_0.c2))