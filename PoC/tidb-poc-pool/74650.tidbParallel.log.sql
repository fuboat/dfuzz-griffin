select  
  44 as c0, 
  ref_1.student_id2 as c1
from 
  students as ref_0
    inner join students as ref_1
          inner join students3 as ref_2
          on (ref_2.ttt &
-- 1191428862
 ref_1.student_id)
        left join (select  
              ref_3.student_id as c0
            from 
              students as ref_3
            where null *
-- 1123914005
 null) as subq_0
        on (ref_2.ttt =
-- 1537166974
 ref_2.xxxxxxxx)
      left join (select  
            ref_4.student_id4 as c0, 
            ref_4.ttt as c1, 
            (select student_id2 from students)
               as c2, 
            ref_4.student_id4 as c3, 
            ref_4.xxxxxxxx as c4
          from 
            students3 as ref_4
          where (((ref_4.ttt is not NULL) 
                and (ref_4.xxxxxxxx >=
-- 1181958007
 ref_4.xxxxxxxx)) 
              and (ref_4.xxxxxxxx OR
-- 1787171368
 ref_4.student_id4)) 
            and (ref_4.ttt AND
-- 902814195
 ref_4.student_id4)) as subq_1
      on (null ^
-- 1893360808
 subq_1.c1)
    on (EXISTS (
        select  
            ref_2.xxxxxxxx as c0, 
            ref_5.xxxxxxxx as c1, 
            subq_1.c1 as c2
          from 
            students3 as ref_5
          where 74 =
-- 2135084701
 ref_5.ttt))
where VALUES
-- 922731303
(
    subq_1.c1) ||
-- 1753390924
 ref_0.student_id3