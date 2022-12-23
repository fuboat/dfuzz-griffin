select  
  ref_6.student_id as c0, 
  coalesce(ref_13.student_id4,
    encode
-- 507881036
(
      17,
      ref_5.student_id2)) as c1, 
  coalesce(ref_4.student_id4,
    ref_6.student_id) as c2, 
  ref_7.xxxxxxxx as c3, 
  ref_6.student_id3 as c4, 
  ref_13.student_id4 as c5, 
  ref_12.student_id2 as c6, 
  ref_11.xxxxxxxx as c7, 
  ref_10.xxxxxxxx as c8
from 
  (select  
            ref_0.ttt as c0, 
            ref_0.student_id4 as c1, 
            ref_0.ttt as c2
          from 
            students3 as ref_0
          where (select xxxxxxxx from students3)
               &&
-- 1310979780
 ref_0.xxxxxxxx) as subq_0
      inner join (select  
              ref_1.xxxxxxxx as c0, 
              ref_1.ttt as c1, 
              ref_1.ttt as c2, 
              ref_1.student_id4 as c3, 
              ref_1.ttt as c4, 
              ref_1.ttt as c5, 
              ref_1.ttt as c6, 
              ref_1.ttt as c7, 
              ref_1.xxxxxxxx as c8, 
              ref_1.ttt as c9, 
              ref_1.xxxxxxxx as c10, 
              ref_1.student_id4 as c11, 
              ref_1.xxxxxxxx as c12
            from 
              students3 as ref_1
            where ref_1.ttt |
-- 1694518525
 ref_1.student_id4) as subq_1
        inner join students3 as ref_2
            inner join students as ref_3
              inner join students3 as ref_4
                right join students as ref_5
                on (ref_4.ttt &
-- 1792531318
 ref_5.student_id2)
              on ((((1=1)) 
                    and ((1<>1))) 
                  and (ref_4.xxxxxxxx is NULL))
            on (ref_2.ttt >=
-- 416292561
 ref_4.student_id4)
          right join students as ref_6
            left join students3 as ref_7
              left join students as ref_8
              on ((ref_7.xxxxxxxx ||
-- 276120047
 ref_7.ttt) 
                  and (ref_8.student_id2 MOD
-- 749856158
 53))
            on (ref_6.student_id2 = ref_8.student_id )
          on (ref_2.student_id4 = ref_7.student_id4 )
        on (subq_1.c9 %
-- 184177381
 80)
      on (subq_1.c1 is not NULL)
    left join students as ref_9
      right join students3 as ref_10
        inner join students3 as ref_11
          inner join students as ref_12
            inner join students3 as ref_13
            on (ref_12.student_id = ref_13.student_id4 )
          on (ref_11.student_id4 = ref_13.student_id4 )
        on (ref_10.student_id4 &
-- 1934946106
 null)
      on ((select xxxxxxxx from students3)
             is not NULL)
    on (ref_10.ttt MOD
-- 87562551
 ref_11.xxxxxxxx)
where (VALUES
-- 1194893451
(
      subq_0.c0) OR
-- 1031338553
 (select xxxxxxxx from students3)
      ) 
  or (coalesce(ref_6.student_id3,
      FIELD
-- 1897690562
(
        (select xxxxxxxx from students3)
          ,
        (select student_id4 from students3)
          )) is NULL)