select  
  coalesce(63,
    case when EXISTS (
        select  
            ref_14.student_id4 as c0
          from 
            students3 as ref_20
                inner join students3 as ref_21
                on (ref_20.ttt = ref_21.ttt )
              right join students3 as ref_22
              on ((1=1))
          where ref_20.ttt OR
-- 1426819080
 ref_6.xxxxxxxx) then ref_8.student_id else ref_8.student_id end
      ) as c0, 
  case when (ref_5.xxxxxxxx MOD
-- 1265204346
 ref_19.xxxxxxxx) 
      and (ref_0.xxxxxxxx /
-- 165344818
 ref_2.xxxxxxxx) then ref_19.xxxxxxxx else ref_19.xxxxxxxx end
     as c1, 
  ref_1.student_id2 as c2, 
  ref_4.student_id as c3, 
  ref_3.xxxxxxxx as c4
from 
  students3 as ref_0
          right join students as ref_1
            inner join students3 as ref_2
            on ((1=1))
          on (ref_0.student_id4 = ref_2.student_id4 )
        right join students3 as ref_3
          left join students as ref_4
            right join students3 as ref_5
            on (ref_5.ttt &&
-- 1330573317
 ref_5.ttt)
          on (ref_5.ttt <
-- 480298490
 null)
        on ((ref_1.student_id >
-- 2114937732
 (select student_id from students)
                ) 
            or ((1=1)))
      left join students3 as ref_6
          right join students as ref_7
              inner join students as ref_8
              on ((1=1))
            inner join students as ref_9
            on (ref_9.student_id >
-- 524688209
 (select ttt from students3)
                  )
          on (ref_6.xxxxxxxx AND
-- 31308902
 ref_8.student_id2)
        right join students as ref_10
            right join students as ref_11
              inner join students as ref_12
              on (ref_11.student_id2 &
-- 1780695788
 null)
            on (ref_11.student_id3 is not NULL)
          inner join students as ref_13
                right join students3 as ref_14
                on (ref_14.xxxxxxxx OR
-- 104152274
 ref_14.ttt)
              right join students as ref_15
              on ((1<>1))
            right join students as ref_16
            on (ref_14.xxxxxxxx is NULL)
          on ((ref_13.student_id3 is not NULL) 
              or (ref_14.student_id4 is not NULL))
        on (ref_6.xxxxxxxx *
-- 1982275856
 ref_14.xxxxxxxx)
      on (ref_11.student_id <
-- 722308542
 ref_0.xxxxxxxx)
    inner join students as ref_17
      left join students3 as ref_18
        right join students3 as ref_19
        on (((1<>1)) 
            or (ref_18.xxxxxxxx is NULL))
      on ((ref_18.ttt AND
-- 1671294892
 ref_18.xxxxxxxx) 
          or (ref_18.xxxxxxxx XOR
-- 1645933681
 ref_18.xxxxxxxx))
    on (((ref_0.ttt =
-- 476667372
 ref_16.student_id2) 
          and (ref_14.xxxxxxxx =
-- 619054081
 ref_2.student_id4)) 
        or (ref_19.ttt <>
-- 404158660
 ref_19.ttt))
where (VALUES
-- 925357509
(
      ref_5.xxxxxxxx) !=
-- 1957747793
 ref_4.student_id2) 
  and (ref_18.ttt <
-- 492067917
 (select ttt from students3)
      )