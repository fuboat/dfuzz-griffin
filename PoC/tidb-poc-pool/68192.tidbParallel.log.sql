select  
  subq_0.c4 as c0, 
  subq_0.c2 as c1, 
  subq_0.c1 as c2, 
  subq_0.c3 as c3, 
  subq_0.c1 as c4, 
  subq_0.c1 as c5, 
  subq_0.c0 as c6, 
  subq_0.c5 as c7
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_1.xxxxxxxx as c1, 
        ref_0.student_id2 as c2, 
        ref_4.student_id3 as c3, 
        ref_0.student_id3 as c4, 
        ref_4.student_id2 as c5
      from 
        students as ref_0
            right join students3 as ref_1
                left join students3 as ref_2
                on (((1<>1)) 
                    and (ref_2.ttt *
-- 180728634
 ref_1.xxxxxxxx))
              left join students as ref_3
              on (ref_3.student_id3 /
-- 1780391104
 (select xxxxxxxx from students3)
                    )
            on (ref_0.student_id3 &&
-- 2115172467
 ref_2.xxxxxxxx)
          right join students as ref_4
          on (ref_1.ttt *
-- 237123558
 ref_0.student_id2)
      where ref_0.student_id is NULL) as subq_0
where (VALUES
-- 1544183718
(
      subq_0.c0) |
-- 434614255
 null) 
  or (subq_0.c1 =
-- 2020909913
 coalesce(null,
      case when subq_0.c0 LIKE
-- 82132043
 subq_0.c3 then case when subq_0.c5 is not NULL then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when subq_0.c5 is not NULL then (select ttt from students3)
             else (select ttt from students3)
             end
           end
        ))