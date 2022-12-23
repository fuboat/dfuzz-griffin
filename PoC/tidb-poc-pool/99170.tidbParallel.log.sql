select  
  ref_2.xxxxxxxx as c0, 
  subq_0.c0 as c1, 
  ref_2.ttt as c2, 
  ref_2.ttt as c3, 
  (select student_id3 from students)
     as c4, 
  ref_0.xxxxxxxx as c5
from 
  students3 as ref_0
    right join (select  
            ref_1.ttt as c0
          from 
            students3 as ref_1
          where ref_1.ttt AND
-- 1638341203
 ref_1.xxxxxxxx) as subq_0
      inner join students3 as ref_2
        left join (select distinct 
              ref_5.student_id2 as c0
            from 
              students as ref_3
                  right join students3 as ref_4
                  on ((ref_3.student_id3 is NULL) 
                      or (ref_4.ttt is not NULL))
                right join students as ref_5
                on (ref_3.student_id2 = ref_5.student_id )
            where (select student_id from students)
                 <>
-- 2141416429
 ref_4.ttt) as subq_1
        on (ref_2.student_id4 = subq_1.c0 )
      on (subq_1.c0 &&
-- 1052646493
 8)
    on (subq_0.c0 is not NULL)
where VALUES
-- 26373053
(
    ref_2.xxxxxxxx) <>
-- 156275812
 case when (ref_2.xxxxxxxx &&
-- 1659510631
 ref_2.xxxxxxxx) 
      and ((ref_2.student_id4 =
-- 1406067367
 ref_2.xxxxxxxx) 
        or ((subq_1.c0 is not NULL) 
          and (ref_0.xxxxxxxx |
-- 1202304040
 ref_0.ttt))) then ref_2.ttt else ref_2.ttt end
    