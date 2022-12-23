select  
  60 as c0, 
  MAKE_SET
-- 1662335664
(
    ref_8.ttt,
    ref_8.xxxxxxxx) as c1, 
  atan2
-- 1340456567
(
    ref_8.xxxxxxxx,
    case when nullif(ref_8.ttt,
          subq_1.c0) OR
-- 928130539
 ref_6.student_id3 then subq_0.c1 else subq_0.c1 end
      ) as c2
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id3 as c6, 
          84 as c7, 
          ref_0.student_id as c8
        from 
          students as ref_0
        where EXISTS (
          select  
              ref_0.student_id2 as c0, 
              2 as c1, 
              ref_1.student_id2 as c2, 
              ref_0.student_id2 as c3
            from 
              students as ref_1
            where (select ttt from students3)
                 <>
-- 740382040
 (select xxxxxxxx from students3)
                )) as subq_0
    inner join students as ref_2
      right join (select  
              ref_3.ttt as c0, 
              ref_3.xxxxxxxx as c1, 
              ref_4.ttt as c2, 
              (select student_id from students)
                 as c3, 
              ref_3.student_id4 as c4, 
              ref_4.ttt as c5
            from 
              students3 as ref_3
                inner join students3 as ref_4
                on (ref_4.student_id4 <>
-- 790102966
 ref_4.student_id4)
            where ((select xxxxxxxx from students3)
                   <
-- 426761527
 ref_4.xxxxxxxx) 
              and (ref_4.xxxxxxxx is NULL)) as subq_1
        inner join students as ref_5
            inner join students as ref_6
            on (null /
-- 1413510974
 100)
          right join students as ref_7
            inner join students3 as ref_8
              inner join students as ref_9
              on (75 MOD
-- 150864827
 ref_9.student_id3)
            on (ref_8.ttt ||
-- 935280134
 ref_8.xxxxxxxx)
          on ((ref_7.student_id2 is NULL) 
              or (ref_8.xxxxxxxx ^
-- 603100422
 ref_7.student_id3))
        on (subq_1.c1 is not NULL)
      on (ref_6.student_id2 XOR
-- 1809738985
 subq_1.c5)
    on (coalesce(subq_0.c6,
          VALUES
-- 654543435
(
            subq_1.c5)) LIKE
-- 56720771
 ref_9.student_id)
where ref_8.ttt is not NULL