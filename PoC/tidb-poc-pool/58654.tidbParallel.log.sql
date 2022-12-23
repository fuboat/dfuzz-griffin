select  
  case when subq_0.c5 is not NULL then subq_0.c0 else subq_0.c0 end
     as c0
from 
  (select  
        ref_5.student_id3 as c0, 
        ref_1.student_id3 as c1, 
        case when (1<>1) then ref_5.student_id else ref_5.student_id end
           as c2, 
        case when ref_5.student_id3 is not NULL then ref_0.student_id3 else ref_0.student_id3 end
           as c3, 
        JSON_REMOVE
-- 669161002
(
          ref_4.xxxxxxxx,
          ref_4.xxxxxxxx) as c4, 
        ref_4.ttt as c5
      from 
        students as ref_0
              inner join students as ref_1
              on (null LIKE
-- 1812282134
 (select ttt from students3)
                    )
            right join students as ref_2
              right join students as ref_3
              on ((ref_2.student_id is not NULL) 
                  or (ref_3.student_id2 is not NULL))
            on ((select xxxxxxxx from students3)
                   <=
-- 1665947468
 (select ttt from students3)
                  )
          inner join students3 as ref_4
            inner join students as ref_5
            on (64 is NULL)
          on (ref_4.xxxxxxxx !=
-- 336465782
 ref_4.ttt)
      where (ref_1.student_id3 LIKE
-- 1472576335
 ref_4.ttt) 
        or (ref_5.student_id is NULL)) as subq_0
where SUBTIME
-- 2065010947
(
    VALUES
-- 395738724
(
      subq_0.c2),
    subq_0.c5) |
-- 1215828993
 subq_0.c4