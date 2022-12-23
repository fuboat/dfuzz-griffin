select  
  61 as c0, 
  coalesce(72,
    case when EXISTS (
        select distinct 
            subq_0.c0 as c0
          from 
            students3 as ref_9
          where ref_9.ttt <
-- 165344818
 subq_0.c1) then subq_0.c0 else subq_0.c0 end
      ) as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4
from 
  (select  
        ref_5.student_id4 as c0, 
        ref_5.ttt as c1
      from 
        students as ref_0
              inner join students as ref_1
                  inner join students as ref_2
                  on (ref_1.student_id = ref_2.student_id )
                inner join students3 as ref_3
                  inner join students as ref_4
                  on ((((ref_3.ttt is NULL) 
                          and (ref_3.xxxxxxxx ^
-- 521035021
 ref_3.student_id4)) 
                        or (ref_3.student_id4 *
-- 150122846
 ref_4.student_id3)) 
                      or (81 MOD
-- 1989806367
 ref_3.xxxxxxxx))
                on (ref_3.ttt <=
-- 1529195746
 ref_3.ttt)
              on (ref_3.xxxxxxxx <=
-- 776532036
 ref_0.student_id2)
            inner join students3 as ref_5
            on (ref_0.student_id2 = ref_5.student_id4 )
          right join students3 as ref_6
            inner join students3 as ref_7
            on (EXISTS (
                select  
                    ref_7.ttt as c0, 
                    ref_8.xxxxxxxx as c1, 
                    ref_7.xxxxxxxx as c2, 
                    ref_8.ttt as c3, 
                    ref_7.xxxxxxxx as c4
                  from 
                    students3 as ref_8
                  where ref_7.student_id4 is not NULL))
          on ((((1<>1)) 
                and (ref_5.xxxxxxxx XOR
-- 2077211388
 ref_3.xxxxxxxx)) 
              and (((ref_7.xxxxxxxx /
-- 1597322404
 ref_6.student_id4) 
                  and ((null |
-- 628974580
 ref_3.xxxxxxxx) 
                    or (ref_5.xxxxxxxx ||
-- 1646478179
 ref_0.student_id))) 
                and (((ref_6.ttt >
-- 1343606042
 ref_6.xxxxxxxx) 
                    or (ref_6.ttt MOD
-- 672655340
 ref_4.student_id)) 
                  and (ref_3.ttt MOD
-- 1433102829
 ref_7.ttt))))
      where ref_5.student_id4 OR
-- 885799631
 coalesce(ref_7.ttt,
          ref_7.ttt)) as subq_0
where (VALUES
-- 311524657
(
      subq_0.c0) &
-- 1036140795
 null) 
  or (subq_0.c0 is NULL)