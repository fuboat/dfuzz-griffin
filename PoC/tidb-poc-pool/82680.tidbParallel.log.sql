select  
  subq_0.c2 as c0, 
  coalesce(29,
    case when (ref_8.student_id3 is NULL) 
        and ((subq_0.c2 &
-- 760313750
 ref_6.xxxxxxxx) 
          or ((1<>1))) then 82 else 82 end
      ) as c1, 
  ref_12.student_id2 as c2, 
  coalesce(ref_11.xxxxxxxx,
    subq_0.c0) as c3, 
  ref_13.student_id2 as c4, 
  WEEKOFYEAR
-- 1695302120
(
    ref_9.student_id2) as c5, 
  FROM_UNIXTIME
-- 242639747
(
    ref_6.ttt) as c6, 
  ref_13.student_id2 as c7, 
  case when (select student_id from students)
         is not NULL then ref_12.student_id2 else ref_12.student_id2 end
     as c8, 
  subq_1.c2 as c9, 
  ref_10.student_id3 as c10, 
  ref_12.student_id2 as c11
from 
  (select  
          ref_3.xxxxxxxx as c0, 
          ref_2.student_id2 as c1, 
          ref_0.ttt as c2, 
          ref_2.student_id as c3, 
          ref_2.student_id2 as c4
        from 
          students3 as ref_0
              right join students3 as ref_1
              on (ref_0.xxxxxxxx XOR
-- 983631233
 ref_0.student_id4)
            right join students as ref_2
              left join students3 as ref_3
              on (ref_2.student_id3 XOR
-- 993967637
 (select ttt from students3)
                    )
            on (ref_0.student_id4 = ref_2.student_id )
        where (ref_1.xxxxxxxx OR
-- 1541027284
 ref_0.xxxxxxxx) 
          or ((ref_0.student_id4 <=
-- 1884167637
 ref_3.xxxxxxxx) 
            or (ref_2.student_id3 ||
-- 1421186593
 ref_0.student_id4))) as subq_0
    inner join (select  
                27 as c0, 
                ref_4.student_id2 as c1, 
                ref_4.student_id as c2, 
                ref_4.student_id3 as c3, 
                ref_4.student_id as c4, 
                ref_4.student_id3 as c5, 
                ref_4.student_id3 as c6, 
                ref_4.student_id2 as c7
              from 
                students as ref_4
              where (((select xxxxxxxx from students3)
                       ||
-- 1725138377
 null) 
                  and (EXISTS (
                    select  
                        ref_5.xxxxxxxx as c0, 
                        ref_4.student_id as c1
                      from 
                        students3 as ref_5
                      where ref_4.student_id3 ^
-- 1858504292
 ref_5.ttt))) 
                and (null XOR
-- 553160358
 null)) as subq_1
          right join students3 as ref_6
          on (((select student_id4 from students3)
                   <=
-- 552473416
 subq_1.c4) 
              or (ref_6.xxxxxxxx ^
-- 40610537
 ref_6.ttt))
        left join students as ref_7
          inner join students as ref_8
          on (ref_7.student_id is NULL)
        on (ref_6.xxxxxxxx &
-- 1984210012
 ref_6.ttt)
      right join students as ref_9
        right join students as ref_10
            right join students3 as ref_11
            on (((ref_10.student_id OR
-- 318561886
 ref_11.ttt) 
                  or ((1=1))) 
                and ((1=1)))
          inner join students as ref_12
            inner join students as ref_13
            on (EXISTS (
                select  
                    ref_13.student_id2 as c0, 
                    ref_12.student_id2 as c1, 
                    ref_13.student_id2 as c2, 
                    ref_14.ttt as c3
                  from 
                    students3 as ref_14
                  where ref_14.xxxxxxxx <
-- 654887343
 ref_14.xxxxxxxx))
          on (ref_11.xxxxxxxx AND
-- 820697697
 (select student_id from students)
                )
        on (ref_9.student_id = ref_11.student_id4 )
      on (ref_8.student_id = ref_11.student_id4 )
    on (subq_0.c4 = ref_11.student_id4 )
where VALUES
-- 917073764
(
    ref_6.ttt) !=
-- 596516649
 ref_6.xxxxxxxx