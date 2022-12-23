select  
  ref_7.xxxxxxxx as c0, 
  (select ttt from students3)
     as c1
from 
  (select  
              ref_0.xxxxxxxx as c0, 
              ref_0.xxxxxxxx as c1
            from 
              students3 as ref_0
            where ((1=1)) 
              and ((1=1))) as subq_0
        inner join students3 as ref_1
          inner join students3 as ref_2
          on (null %
-- 1507682268
 ref_1.xxxxxxxx)
        on ((select xxxxxxxx from students3)
               is not NULL)
      left join students3 as ref_3
            inner join students3 as ref_4
            on (ref_3.xxxxxxxx LIKE
-- 1413310039
 ref_3.student_id4)
          inner join (select  
                ref_5.ttt as c0, 
                ref_5.ttt as c1, 
                ref_5.student_id4 as c2, 
                ref_5.xxxxxxxx as c3, 
                ref_5.student_id4 as c4, 
                (select ttt from students3)
                   as c5, 
                ref_5.student_id4 as c6
              from 
                students3 as ref_5
              where (select student_id4 from students3)
                   ^
-- 1788243667
 ref_5.xxxxxxxx) as subq_1
          on ((1=1))
        inner join (select  
              ref_6.ttt as c0, 
              ref_6.student_id4 as c1
            from 
              students3 as ref_6
            where (((ref_6.student_id4 <
-- 6177621
 ref_6.student_id4) 
                  and ((ref_6.ttt AND
-- 1826219339
 ref_6.xxxxxxxx) 
                    or (ref_6.ttt &
-- 1696498324
 ref_6.student_id4))) 
                and ((ref_6.ttt <
-- 1694132185
 ref_6.student_id4) 
                  or ((1=1)))) 
              and ((1=1))) as subq_2
        on (subq_1.c1 >
-- 1527437933
 ref_3.xxxxxxxx)
      on (subq_1.c6 =
-- 1825656873
 (select xxxxxxxx from students3)
            )
    inner join students3 as ref_7
    on (VALUES
-- 1218374183
(
          ref_7.xxxxxxxx) >=
-- 1157291926
 nullif(subq_1.c2,
          ref_1.student_id4))
where subq_0.c1 is NULL