select  
  case when subq_0.c0 %
-- 258493785
 ref_2.xxxxxxxx then subq_0.c1 else subq_0.c1 end
     as c0, 
  subq_0.c1 as c1, 
  ref_3.xxxxxxxx as c2, 
  (select student_id4 from students3)
     as c3, 
  subq_0.c0 as c4, 
  subq_0.c2 as c5, 
  subq_0.c6 as c6, 
  ref_3.ttt as c7
from 
  (select  
            ref_0.student_id as c0, 
            (select student_id3 from students)
               as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id3 as c3, 
            ref_0.student_id2 as c4, 
            4 as c5, 
            (select ttt from students3)
               as c6, 
            ref_0.student_id3 as c7
          from 
            students as ref_0
          where (EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_0.student_id as c1, 
                  ref_0.student_id3 as c2, 
                  ref_0.student_id as c3, 
                  ref_0.student_id as c4, 
                  ref_1.student_id3 as c5
                from 
                  students as ref_1
                where ((select xxxxxxxx from students3)
                       &
-- 1653005979
 null) 
                  or (ref_0.student_id is NULL))) 
            or ((select ttt from students3)
                 <=
-- 298374069
 null)) as subq_0
      right join students3 as ref_2
      on (subq_0.c6 %
-- 1675498940
 subq_0.c6)
    right join students3 as ref_3
    on (subq_0.c6 = ref_3.ttt )
where ((VALUES
-- 64143910
(
        subq_0.c6) <=
-- 1485039129
 61) 
    and ((coalesce(ref_2.xxxxxxxx,
          ref_3.xxxxxxxx) ^
-- 1005555898
 ref_2.xxxxxxxx) 
      and (ref_2.student_id4 AND
-- 204393169
 subq_0.c1))) 
  or ((ref_3.ttt *
-- 2011261157
 ref_3.xxxxxxxx) 
    and ((EXISTS (
        select  
            ref_4.student_id as c0, 
            ref_3.xxxxxxxx as c1, 
            ref_3.student_id4 as c2, 
            subq_0.c1 as c3, 
            ref_3.ttt as c4, 
            subq_0.c7 as c5, 
            ref_2.student_id4 as c6, 
            ref_2.ttt as c7, 
            ref_2.student_id4 as c8, 
            subq_0.c2 as c9, 
            (select student_id from students)
               as c10, 
            ref_2.ttt as c11, 
            ref_4.student_id2 as c12, 
            ref_4.student_id2 as c13, 
            ref_3.xxxxxxxx as c14
          from 
            students as ref_4
          where ref_3.ttt *
-- 1475160574
 (select ttt from students3)
              )) 
      and ((ref_3.xxxxxxxx is not NULL) 
        and ((subq_0.c2 <=
-- 546677694
 ref_2.ttt) 
          or (((ref_2.ttt MOD
-- 955982431
 subq_0.c3) 
              or (62 /
-- 1490865220
 90)) 
            or (ref_2.xxxxxxxx is NULL))))))