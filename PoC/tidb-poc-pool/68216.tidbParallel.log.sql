select  
  subq_1.c1 as c0, 
  case when subq_1.c2 is not NULL then (select student_id3 from students)
       else (select student_id3 from students)
       end
     as c1, 
  subq_1.c3 as c2, 
  subq_1.c3 as c3, 
  46 as c4, 
  (select student_id2 from students)
     as c5, 
  subq_1.c0 as c6, 
  subq_1.c3 as c7, 
  coalesce(subq_1.c0,
    subq_1.c0) as c8, 
  nullif(subq_1.c2,
    subq_1.c3) as c9, 
  subq_1.c3 as c10, 
  subq_1.c1 as c11, 
  subq_1.c2 as c12, 
  subq_1.c3 as c13
from 
  (select  
        subq_0.c8 as c0, 
        subq_0.c5 as c1, 
        subq_0.c10 as c2, 
        (select xxxxxxxx from students3)
           as c3
      from 
        (select  
              ref_0.student_id2 as c0, 
              ref_0.student_id2 as c1, 
              ref_2.student_id2 as c2, 
              ref_2.student_id as c3, 
              ref_0.student_id3 as c4, 
              ref_2.student_id2 as c5, 
              ref_2.student_id as c6, 
              ref_0.student_id2 as c7, 
              ref_2.student_id3 as c8, 
              ref_0.student_id3 as c9, 
              ref_1.xxxxxxxx as c10, 
              ref_1.ttt as c11, 
              ref_0.student_id as c12
            from 
              students as ref_0
                  right join students3 as ref_1
                  on ((ref_1.ttt >
-- 835787884
 ref_1.xxxxxxxx) 
                      or ((1<>1)))
                left join students as ref_2
                on (ref_2.student_id <>
-- 2040718861
 ref_1.ttt)
            where (ref_2.student_id3 is not NULL) 
              or ((1<>1))) as subq_0
      where (subq_0.c10 <=
-- 1411681975
 subq_0.c7) 
        or ((1=1))) as subq_1
where subq_1.c3 &&
-- 1464860959
 coalesce(VALUES
-- 157100161
(
      subq_1.c1),
    case when subq_1.c3 <=
-- 1158366445
 case when (((null *
-- 1166024100
 (select ttt from students3)
                    ) 
                and (subq_1.c1 is NULL)) 
              and ((subq_1.c3 =
-- 393352512
 subq_1.c2) 
                or (subq_1.c3 is not NULL))) 
            and (subq_1.c2 AND
-- 527271028
 subq_1.c2) then (select ttt from students3)
             else (select ttt from students3)
             end
           then (select ttt from students3)
         else (select ttt from students3)
         end
      )