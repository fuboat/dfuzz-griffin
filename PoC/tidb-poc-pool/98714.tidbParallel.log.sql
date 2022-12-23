select  
  ref_5.student_id as c0, 
  subq_0.c0 as c1, 
  ref_3.ttt as c2, 
  AES_ENCRYPT
-- 1341443181
(
    ref_2.xxxxxxxx,
    ref_2.xxxxxxxx) as c3, 
  ref_0.student_id4 as c4, 
  nullif(ref_0.xxxxxxxx,
    ref_3.xxxxxxxx) as c5, 
  ATAN2
-- 695466127
(
    case when ref_3.ttt <>
-- 1472713773
 ref_4.student_id then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
      ,
    ref_3.ttt) as c6, 
  ref_9.student_id4 as c7, 
  subq_0.c0 as c8, 
  ref_9.ttt as c9, 
  subq_0.c0 as c10
from 
  students3 as ref_0
          inner join students3 as ref_1
            inner join students3 as ref_2
              left join students3 as ref_3
                right join students as ref_4
                  right join students as ref_5
                  on (ref_4.student_id is not NULL)
                on (ref_3.student_id4 = ref_5.student_id )
              on ((ref_4.student_id2 is NULL) 
                  or (ref_3.ttt |
-- 1338299904
 ref_5.student_id2))
            on (ref_3.xxxxxxxx %
-- 135497281
 ref_3.ttt)
          on (ref_0.student_id4 = ref_3.student_id4 )
        inner join (select  
              ref_6.student_id2 as c0
            from 
              students as ref_6
            where ref_6.student_id3 AND
-- 861543921
 null) as subq_0
        on (((ref_4.student_id2 ^
-- 738393740
 ref_4.student_id2) 
              or (subq_0.c0 is NULL)) 
            and ((ref_0.xxxxxxxx >=
-- 364319529
 null) 
              or (subq_0.c0 OR
-- 1051858969
 ref_1.ttt)))
      inner join (select  
            ref_7.student_id3 as c0, 
            ref_7.student_id as c1, 
            ref_7.student_id3 as c2, 
            ref_7.student_id as c3, 
            ref_7.student_id3 as c4, 
            ref_7.student_id2 as c5, 
            ref_7.student_id2 as c6
          from 
            students as ref_7
          where ref_7.student_id2 is NULL) as subq_1
      on (subq_1.c5 XOR
-- 1001089438
 subq_1.c6)
    left join students3 as ref_8
        inner join students3 as ref_9
          right join students3 as ref_10
          on (ref_9.xxxxxxxx = ref_10.xxxxxxxx )
        on (ref_8.ttt =
-- 1335939811
 ref_9.xxxxxxxx)
      right join (select  
            (select student_id3 from students)
               as c0, 
            ref_14.student_id4 as c1, 
            ref_13.ttt as c2, 
            ref_11.xxxxxxxx as c3
          from 
            students3 as ref_11
              left join students3 as ref_12
                  right join students3 as ref_13
                  on (ref_12.xxxxxxxx <>
-- 1057467587
 ref_13.xxxxxxxx)
                inner join students3 as ref_14
                  inner join students as ref_15
                  on (((select student_id4 from students3)
                           OR
-- 1051858969
 ref_14.ttt) 
                      and (ref_14.ttt &
-- 760313750
 ref_14.xxxxxxxx))
                on (null %
-- 1131176229
 ref_12.student_id4)
              on (((1=1)) 
                  or (((1<>1)) 
                    or (null ||
-- 2030449291
 (select xxxxxxxx from students3)
                        )))
          where ref_13.student_id4 >=
-- 1781999754
 ref_14.xxxxxxxx) as subq_2
      on ((1<>1))
    on ((ref_9.ttt AND
-- 474613996
 subq_1.c0) 
        or (ref_1.xxxxxxxx is not NULL))
where subq_2.c3 <=
-- 711845894
 VALUES
-- 1675439379
(
    ref_0.ttt)