select  
  (select student_id2 from students)
     as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_0.student_id3 as c0, 
        ref_2.student_id2 as c1
      from 
        students as ref_0
                inner join students as ref_1
                on (((select ttt from students3)
                         &&
-- 1194953865
 (select xxxxxxxx from students3)
                        ) 
                    and (null <
-- 601385644
 (select xxxxxxxx from students3)
                        ))
              inner join students as ref_2
              on (ref_0.student_id3 ^
-- 1291554098
 (select xxxxxxxx from students3)
                    )
            left join students3 as ref_3
              inner join students as ref_4
              on ((select student_id3 from students)
                     is not NULL)
            on (ref_0.student_id3 = ref_4.student_id )
          right join students3 as ref_5
          on (ref_1.student_id3 = ref_5.student_id4 )
      where ((1=1)) 
        or ((ref_3.xxxxxxxx ^
-- 1894519218
 ref_3.xxxxxxxx) 
          or ((ref_1.student_id3 *
-- 1231192379
 ref_1.student_id) 
            and ((ref_1.student_id2 is NULL) 
              or (((1<>1)) 
                or ((1<>1))))))) as subq_0
where (NULLIF
-- 1155505365
(
      subq_0.c1,
      null) <
-- 1450573622
 coalesce(null,
      (select ttt from students3)
        )) 
  or (((((1=1)) 
        and (subq_0.c1 /
-- 1789366143
 subq_0.c0)) 
      and (subq_0.c0 is NULL)) 
    or ((VALUES
-- 1424415507
(
          subq_0.c0) MOD
-- 1989806367
 null) 
      and (EXISTS (
        select  
            ref_6.student_id4 as c0
          from 
            students3 as ref_6
          where ((ref_6.xxxxxxxx |
-- 1959343768
 ref_6.xxxxxxxx) 
              and (ref_6.xxxxxxxx /
-- 1432114613
 ref_6.ttt)) 
            or (ref_6.ttt ^
-- 1404196431
 ref_6.ttt)))))