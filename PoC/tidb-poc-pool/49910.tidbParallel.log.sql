select  
  ref_4.student_id2 as c0, 
  ref_1.student_id2 as c1, 
  ref_1.student_id3 as c2, 
  ref_1.student_id3 as c3
from 
  (select  
          ref_0.ttt as c0, 
          QUARTER
-- 1907925229
(
            ref_0.student_id4) as c1, 
          ref_0.student_id4 as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.student_id4 as c4, 
          ref_0.xxxxxxxx as c5, 
          ref_0.ttt as c6, 
          ref_0.xxxxxxxx as c7, 
          (select student_id from students)
             as c8
        from 
          students3 as ref_0
        where ref_0.student_id4 >=
-- 1435203169
 ref_0.ttt) as subq_0
    inner join students as ref_1
            right join students as ref_2
            on ((((select xxxxxxxx from students3)
                       ^
-- 991876679
 (select ttt from students3)
                      ) 
                  or (EXISTS (
                    select  
                        ref_3.student_id3 as c0, 
                        ref_3.student_id2 as c1, 
                        ref_1.student_id3 as c2
                      from 
                        students as ref_3
                      where ref_3.student_id is not NULL))) 
                and ((1=1)))
          inner join students as ref_4
            inner join students as ref_5
            on ((null <
-- 925127529
 null) 
                and (null ^
-- 991876679
 (select ttt from students3)
                    ))
          on (ref_1.student_id2 = ref_4.student_id )
        inner join (select  
              ref_6.ttt as c0, 
              ref_6.ttt as c1, 
              ref_6.xxxxxxxx as c2, 
              ref_6.student_id4 as c3, 
              (select student_id2 from students)
                 as c4, 
              ref_6.student_id4 as c5
            from 
              students3 as ref_6
            where ref_6.student_id4 <
-- 67608256
 22) as subq_1
        on (ref_2.student_id2 is NULL)
      left join (select  
            ref_7.xxxxxxxx as c0
          from 
            students3 as ref_7
          where ref_7.student_id4 =
-- 83668599
 ref_7.ttt) as subq_2
      on (case when subq_2.c0 is not NULL then subq_1.c1 else subq_1.c1 end
             ||
-- 1339218093
 ref_2.student_id)
    on (subq_0.c3 %
-- 192331047
 subq_1.c0)
where (coalesce(subq_0.c1,
      right
-- 252824286
(
        ref_2.student_id,
        subq_0.c6)) !=
-- 1041531696
 VALUES
-- 1475900466
(
      subq_1.c2)) 
  or ((1=1))