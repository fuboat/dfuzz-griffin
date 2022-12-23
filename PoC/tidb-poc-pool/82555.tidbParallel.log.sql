select  
  subq_0.c4 as c0
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_2.student_id3 as c1, 
        ref_3.student_id2 as c2, 
        71 as c3, 
        (select student_id4 from students3)
           as c4, 
        ref_4.ttt as c5, 
        ref_0.student_id2 as c6, 
        ref_1.student_id2 as c7
      from 
        students as ref_0
            right join students as ref_1
                inner join students as ref_2
                on ((ref_2.student_id2 <
-- 1793957324
 (select xxxxxxxx from students3)
                        ) 
                    or ((select student_id4 from students3)
                         /
-- 737131575
 ref_1.student_id3))
              inner join students as ref_3
              on ((null XOR
-- 281727883
 ref_3.student_id3) 
                  or ((select ttt from students3)
                       &&
-- 1848022578
 (select xxxxxxxx from students3)
                      ))
            on (ref_2.student_id &&
-- 1643283209
 null)
          inner join students3 as ref_4
          on (ref_4.xxxxxxxx <>
-- 972794556
 ref_4.ttt)
      where ref_4.xxxxxxxx is not NULL) as subq_0
where coalesce(coalesce(case when (1<>1) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      case when subq_0.c5 AND
-- 1750811505
 subq_0.c1 then VALUES
-- 2136415742
(
          subq_0.c1) else VALUES
-- 2136415742
(
          subq_0.c1) end
        ),
    (select xxxxxxxx from students3)
      ) %
-- 766991927
 case when subq_0.c7 is not NULL then subq_0.c6 else subq_0.c6 end
    