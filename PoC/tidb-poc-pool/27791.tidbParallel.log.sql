select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_1.student_id2 as c0, 
        ref_1.student_id as c1
      from 
        students as ref_0
              right join students as ref_1
              on (null >
-- 524688209
 63)
            left join students3 as ref_2
            on (ref_2.ttt !=
-- 1957747793
 ref_2.student_id4)
          right join students as ref_3
            inner join students3 as ref_4
            on (ref_4.ttt <
-- 601385644
 ref_4.xxxxxxxx)
          on (ref_2.xxxxxxxx = ref_4.xxxxxxxx )
      where (ref_1.student_id2 &
-- 752392754
 ref_0.student_id2) 
        or ((ref_4.ttt is not NULL) 
          and (ref_3.student_id3 is not NULL))) as subq_0
where case when reverse
-- 2136520918
(
        subq_0.c1) *
-- 378409503
 null then case when (EXISTS (
          select  
              subq_0.c1 as c0, 
              ref_5.ttt as c1, 
              subq_0.c1 as c2, 
              ref_5.ttt as c3
            from 
              students3 as ref_5
            where (1<>1))) 
        and (EXISTS (
          select  
              ref_7.student_id as c0, 
              ref_6.xxxxxxxx as c1, 
              ref_7.student_id3 as c2, 
              85 as c3, 
              subq_0.c0 as c4
            from 
              students3 as ref_6
                right join students as ref_7
                  inner join students3 as ref_8
                  on (ref_7.student_id = ref_8.student_id4 )
                on (ref_6.xxxxxxxx OR
-- 159473059
 ref_6.xxxxxxxx)
            where ref_7.student_id2 is NULL)) then VALUES
-- 1675439379
(
        subq_0.c0) else VALUES
-- 1675439379
(
        subq_0.c0) end
       else case when (EXISTS (
          select  
              subq_0.c1 as c0, 
              ref_5.ttt as c1, 
              subq_0.c1 as c2, 
              ref_5.ttt as c3
            from 
              students3 as ref_5
            where (1<>1))) 
        and (EXISTS (
          select  
              ref_7.student_id as c0, 
              ref_6.xxxxxxxx as c1, 
              ref_7.student_id3 as c2, 
              85 as c3, 
              subq_0.c0 as c4
            from 
              students3 as ref_6
                right join students as ref_7
                  inner join students3 as ref_8
                  on (ref_7.student_id = ref_8.student_id4 )
                on (ref_6.xxxxxxxx OR
-- 159473059
 ref_6.xxxxxxxx)
            where ref_7.student_id2 is NULL)) then VALUES
-- 1675439379
(
        subq_0.c0) else VALUES
-- 1675439379
(
        subq_0.c0) end
       end
     OR
-- 1243439214
 subq_0.c0