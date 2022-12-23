select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_2.c0 as c2, 
  95 as c3, 
  subq_1.c3 as c4, 
  subq_2.c0 as c5, 
  case when ref_4.student_id2 is not NULL then subq_2.c0 else subq_2.c0 end
     as c6, 
  ref_3.student_id3 as c7, 
  ref_3.student_id2 as c8, 
  subq_1.c1 as c9, 
  nullif(31,
    ref_3.student_id2) as c10
from 
  (select  
          case when (1<>1) then ref_0.student_id2 else ref_0.student_id2 end
             as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id3 as c3
        from 
          students as ref_0
        where (select ttt from students3)
             %
-- 547305418
 coalesce(null,
            null)) as subq_0
    right join (select  
              ref_2.ttt as c0, 
              ref_1.xxxxxxxx as c1, 
              ref_2.xxxxxxxx as c2, 
              ref_1.student_id4 as c3, 
              ref_2.xxxxxxxx as c4, 
              ref_1.xxxxxxxx as c5, 
              82 as c6, 
              ref_2.xxxxxxxx as c7, 
              ref_1.ttt as c8, 
              ref_1.ttt as c9, 
              ref_2.xxxxxxxx as c10
            from 
              students3 as ref_1
                right join students3 as ref_2
                on (((ref_1.xxxxxxxx >=
-- 328470209
 ref_2.student_id4) 
                      or ((1=1))) 
                    or (ref_2.ttt >=
-- 1533500750
 ref_2.xxxxxxxx))
            where ref_1.xxxxxxxx >
-- 1839218782
 ref_2.xxxxxxxx) as subq_1
        inner join students as ref_3
          left join students as ref_4
          on (ref_3.student_id3 = ref_4.student_id )
        on ((((ref_3.student_id2 is NULL) 
                or (subq_1.c2 >=
-- 328470209
 ref_4.student_id3)) 
              or (subq_1.c9 AND
-- 345500907
 subq_1.c4)) 
            and (ref_4.student_id LIKE
-- 275250736
 subq_1.c0))
      right join (select  
            (select student_id2 from students)
               as c0
          from 
            students3 as ref_5
          where (ref_5.xxxxxxxx >
-- 1306116306
 ref_5.student_id4) 
            or (ref_5.xxxxxxxx OR
-- 113521870
 ref_5.student_id4)) as subq_2
      on (((subq_2.c0 AND
-- 947253929
 55) 
            and (subq_1.c9 |
-- 427338994
 subq_1.c10)) 
          and (ref_4.student_id is not NULL))
    on (59 ^
-- 917821083
 subq_1.c1)
where subq_1.c9 <
-- 164116154
 case when ref_4.student_id <=
-- 557465977
 VALUES
-- 909405049
(
        subq_1.c8) then subq_1.c1 else subq_1.c1 end
    