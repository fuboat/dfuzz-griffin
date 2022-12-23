select  
  (select student_id2 from students)
     as c0, 
  case when subq_2.c1 &&
-- 1343951408
 subq_1.c2 then case when subq_0.c10 ^
-- 705306690
 subq_0.c12 then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
       else case when subq_0.c10 ^
-- 705306690
 subq_0.c12 then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
       end
     as c1, 
  subq_1.c2 as c2, 
  ref_5.student_id4 as c3, 
  77 as c4, 
  subq_2.c1 as c5, 
  subq_0.c11 as c6, 
  ref_8.student_id as c7, 
  ref_5.xxxxxxxx as c8
from 
  students as ref_0
      left join (select  
              ref_1.student_id4 as c0, 
              ref_1.xxxxxxxx as c1, 
              ref_2.xxxxxxxx as c2, 
              ref_1.ttt as c3, 
              ref_2.student_id4 as c4, 
              ref_2.ttt as c5, 
              ref_1.xxxxxxxx as c6, 
              68 as c7, 
              ref_1.xxxxxxxx as c8, 
              ref_2.ttt as c9, 
              ref_1.xxxxxxxx as c10, 
              ref_1.student_id4 as c11, 
              ref_1.ttt as c12, 
              ref_2.student_id4 as c13, 
              ref_1.ttt as c14, 
              ref_2.ttt as c15
            from 
              students3 as ref_1
                inner join students3 as ref_2
                on (ref_1.xxxxxxxx is NULL)
            where ref_1.ttt &&
-- 737433515
 null) as subq_0
        inner join students3 as ref_3
              right join students3 as ref_4
              on ((ref_4.student_id4 <
-- 614347369
 ref_4.xxxxxxxx) 
                  and ((ref_3.ttt <
-- 2018468875
 ref_4.xxxxxxxx) 
                    or (ref_4.ttt &&
-- 737433515
 ref_4.xxxxxxxx)))
            right join students3 as ref_5
            on (ref_5.xxxxxxxx /
-- 1685051756
 ref_4.xxxxxxxx)
          right join (select  
                ref_6.student_id4 as c0, 
                ref_6.student_id4 as c1, 
                ref_6.student_id4 as c2
              from 
                students3 as ref_6
              where EXISTS (
                select  
                    ref_7.student_id as c0, 
                    ref_7.student_id as c1, 
                    ref_7.student_id3 as c2, 
                    ref_6.ttt as c3
                  from 
                    students as ref_7
                  where ref_7.student_id3 is not NULL)) as subq_1
          on (((1<>1)) 
              and (ref_3.xxxxxxxx is not NULL))
        on (subq_0.c10 = ref_4.xxxxxxxx )
      on ((ref_3.xxxxxxxx is NULL) 
          or ((subq_0.c13 >=
-- 2005412218
 subq_0.c13) 
            and (subq_1.c2 *
-- 1737130882
 subq_0.c15)))
    left join students as ref_8
      right join (select  
            ref_9.student_id4 as c0, 
            (select ttt from students3)
               as c1
          from 
            students3 as ref_9
          where (ref_9.student_id4 is not NULL) 
            and (((select student_id4 from students3)
                   >=
-- 2005412218
 ref_9.student_id4) 
              or (80 is NULL))) as subq_2
      on ((1=1))
    on (ref_4.ttt = subq_2.c1 )
where (VALUES
-- 290409436
(
      subq_2.c0) &&
-- 1300228156
 subq_0.c9) 
  or (ref_4.xxxxxxxx OR
-- 1810481351
 ref_5.student_id4)