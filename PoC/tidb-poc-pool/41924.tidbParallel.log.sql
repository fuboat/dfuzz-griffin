select  
  nullif(subq_0.c5,
    subq_0.c6) as c0, 
  subq_0.c2 as c1, 
  subq_0.c6 as c2
from 
  (select  
        ref_7.student_id2 as c0, 
        ref_4.student_id2 as c1, 
        ref_3.student_id3 as c2, 
        ref_3.student_id2 as c3, 
        ref_0.student_id4 as c4, 
        ref_5.ttt as c5, 
        ref_2.ttt as c6, 
        ref_5.student_id4 as c7
      from 
        students3 as ref_0
            inner join students3 as ref_1
              right join students3 as ref_2
              on (ref_2.ttt is NULL)
            on (ref_1.ttt *
-- 1106712802
 ref_0.student_id4)
          left join students as ref_3
                right join students as ref_4
                on (ref_4.student_id3 is not NULL)
              inner join students3 as ref_5
                inner join students as ref_6
                on (ref_6.student_id3 AND
-- 1642880241
 ref_5.xxxxxxxx)
              on (ref_3.student_id = ref_6.student_id )
            inner join students as ref_7
            on (ref_7.student_id is NULL)
          on ((((ref_2.xxxxxxxx AND
-- 2112444871
 ref_0.ttt) 
                  and (ref_1.ttt OR
-- 846238380
 ref_1.student_id4)) 
                or (ref_7.student_id3 %
-- 574502632
 ref_1.ttt)) 
              and (ref_6.student_id3 is not NULL))
      where coalesce(ref_2.ttt,
          (select ttt from students3)
            ) ||
-- 1857347370
 ref_5.ttt) as subq_0
where null XOR
-- 1700864693
 case when (subq_0.c5 is NULL) 
      and (null |
-- 5896640
 case when subq_0.c1 %
-- 574502632
 subq_0.c6 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ) then case when subq_0.c0 is not NULL then VALUES
-- 674479158
(
        subq_0.c0) else VALUES
-- 674479158
(
        subq_0.c0) end
       else case when subq_0.c0 is not NULL then VALUES
-- 674479158
(
        subq_0.c0) else VALUES
-- 674479158
(
        subq_0.c0) end
       end
    