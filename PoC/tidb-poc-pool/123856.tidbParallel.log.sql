select  
  ref_5.ttt as c0, 
  91 as c1, 
  ref_14.student_id2 as c2, 
  ref_3.student_id4 as c3, 
  ref_6.xxxxxxxx as c4, 
  (select student_id2 from students)
     as c5, 
  ref_4.xxxxxxxx as c6, 
  ref_11.xxxxxxxx as c7, 
  ref_16.student_id4 as c8, 
  coalesce(ref_0.student_id,
    subq_1.c3) as c9, 
  ref_11.ttt as c10, 
  ref_2.student_id2 as c11
from 
  students as ref_0
            left join students3 as ref_1
            on (ref_1.ttt <>
-- 1776808933
 ref_0.student_id)
          inner join students as ref_2
              right join students3 as ref_3
                right join students3 as ref_4
                on (ref_3.ttt = ref_4.ttt )
              on (ref_4.student_id4 OR
-- 358532290
 ref_3.ttt)
            inner join students3 as ref_5
            on ((((ref_3.student_id4 AND
-- 552910253
 ref_4.ttt) 
                    and (ref_4.ttt /
-- 771151432
 ref_5.xxxxxxxx)) 
                  or (null <=
-- 1431419379
 ref_5.xxxxxxxx)) 
                or (ref_5.ttt MOD
-- 389040743
 ref_3.student_id4))
          on (ref_1.ttt &&
-- 959997301
 ref_4.xxxxxxxx)
        left join students3 as ref_6
          inner join students as ref_7
          on ((1<>1))
        on (ref_4.ttt =
-- 1555319301
 ref_4.xxxxxxxx)
      right join (select  
            ref_8.ttt as c0, 
            ref_8.ttt as c1
          from 
            students3 as ref_8
          where ref_8.ttt |
-- 40610537
 ref_8.student_id4) as subq_0
      on (ref_5.xxxxxxxx <=
-- 238962600
 (select student_id4 from students3)
            )
    inner join (select  
            ref_9.ttt as c0, 
            ref_9.student_id4 as c1, 
            ref_10.student_id4 as c2, 
            ref_9.student_id4 as c3, 
            ref_10.student_id4 as c4, 
            ref_9.ttt as c5, 
            ref_9.student_id4 as c6
          from 
            students3 as ref_9
              inner join students3 as ref_10
              on (ref_10.xxxxxxxx AND
-- 1545032460
 ref_9.ttt)
          where ref_10.ttt !=
-- 1804289383
 (select ttt from students3)
              ) as subq_1
      inner join students3 as ref_11
            inner join students3 as ref_12
              left join students3 as ref_13
                right join students as ref_14
                on (ref_13.student_id4 = ref_14.student_id )
              on ((ref_14.student_id ^
-- 1190668363
 ref_12.student_id4) 
                  and ((ref_12.ttt %
-- 1125898167
 ref_12.ttt) 
                    and (ref_13.xxxxxxxx OR
-- 1243439214
 ref_13.ttt)))
            on ((ref_11.xxxxxxxx is not NULL) 
                or ((ref_11.ttt *
-- 352406219
 ref_13.ttt) 
                  and (ref_11.student_id4 is NULL)))
          inner join students as ref_15
          on (ref_11.student_id4 !=
-- 1967513926
 ref_14.student_id2)
        right join students3 as ref_16
          inner join students3 as ref_17
          on (ref_16.xxxxxxxx is not NULL)
        on (ref_15.student_id2 = ref_17.student_id4 )
      on (subq_1.c0 MOD
-- 389040743
 subq_1.c4)
    on ((ref_1.xxxxxxxx MOD
-- 2004504234
 subq_1.c2) 
        and (24 >=
-- 982936784
 nullif(subq_0.c0,
            ref_4.ttt)))
where ref_13.xxxxxxxx !=
-- 1726956429
 case when coalesce(VALUES
-- 63056055
(
          ref_5.ttt),
        ref_0.student_id2) >
-- 1197352298
 ref_3.ttt then ref_13.ttt else ref_13.ttt end
    