select  
  subq_0.c1 as c0
from 
  (select  
          ref_1.student_id2 as c0, 
          ref_0.student_id3 as c1, 
          ref_3.ttt as c2, 
          ref_1.student_id as c3, 
          ref_1.student_id3 as c4, 
          1 as c5
        from 
          students as ref_0
                inner join students as ref_1
                on (ref_0.student_id3 <>
-- 1876855542
 ref_1.student_id)
              left join students as ref_2
              on (ref_1.student_id3 >
-- 292218004
 (select ttt from students3)
                    )
            inner join students3 as ref_3
            on (ref_3.ttt LIKE
-- 1144522535
 ref_3.ttt)
        where (1<>1)) as subq_0
    left join (select  
          ref_4.xxxxxxxx as c0, 
          ref_4.xxxxxxxx as c1, 
          ref_4.student_id4 as c2, 
          ref_4.student_id4 as c3, 
          ref_4.xxxxxxxx as c4, 
          ref_4.student_id4 as c5, 
          ref_4.student_id4 as c6, 
          ref_4.ttt as c7, 
          ref_4.student_id4 as c8, 
          ref_4.ttt as c9
        from 
          students3 as ref_4
        where EXISTS (
          select  
              (select xxxxxxxx from students3)
                 as c0, 
              ref_5.ttt as c1, 
              ref_5.student_id4 as c2, 
              ref_5.student_id4 as c3, 
              ref_4.ttt as c4
            from 
              students3 as ref_5
            where EXISTS (
              select  
                  ref_6.ttt as c0, 
                  ref_4.ttt as c1
                from 
                  students3 as ref_6
                where (EXISTS (
                    select  
                        ref_4.student_id4 as c0
                      from 
                        students as ref_7
                      where (1=1))) 
                  or (ref_4.ttt is NULL)))) as subq_1
    on (subq_1.c7 &&
-- 1330573317
 null)
where (VALUES
-- 1118520168
(
      subq_1.c7) ||
-- 639806732
 subq_1.c7) 
  and (((select ttt from students3)
         LIKE
-- 1144522535
 subq_0.c2) 
    or (subq_1.c0 %
-- 511702305
 subq_1.c9))