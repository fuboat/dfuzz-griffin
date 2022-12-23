select  
  ref_16.student_id3 as c0, 
  subq_0.c2 as c1, 
  subq_2.c1 as c2
from 
  (select  
              ref_1.student_id4 as c0, 
              ref_1.ttt as c1, 
              ref_1.xxxxxxxx as c2, 
              ref_0.student_id4 as c3, 
              ref_0.xxxxxxxx as c4
            from 
              students3 as ref_0
                left join students3 as ref_1
                on (ref_0.student_id4 <
-- 1012502954
 ref_1.ttt)
            where ((select student_id from students)
                   ||
-- 1646478179
 ref_0.ttt) 
              and (ref_0.ttt ||
-- 1909850543
 null)) as subq_0
        inner join students as ref_2
              inner join students as ref_3
              on ((select ttt from students3)
                     &&
-- 1330573317
 null)
            inner join students as ref_4
            on (ref_2.student_id2 = ref_4.student_id )
          left join students3 as ref_5
          on (ref_3.student_id ^
-- 19485054
 ref_4.student_id)
        on (subq_0.c4 MOD
-- 1874799051
 subq_0.c2)
      inner join students3 as ref_6
        right join students as ref_7
        on (ref_7.student_id is not NULL)
      on (ref_6.xxxxxxxx |
-- 74552805
 ref_6.xxxxxxxx)
    right join (select  
              ref_8.student_id4 as c0, 
              ref_8.student_id4 as c1, 
              ref_8.ttt as c2, 
              (select student_id3 from students)
                 as c3, 
              ref_8.ttt as c4, 
              (select student_id4 from students3)
                 as c5, 
              ref_8.student_id4 as c6, 
              ref_8.ttt as c7, 
              ref_8.student_id4 as c8, 
              ref_8.ttt as c9, 
              ref_8.student_id4 as c10, 
              ref_8.xxxxxxxx as c11, 
              ref_8.xxxxxxxx as c12, 
              ref_8.ttt as c13
            from 
              students3 as ref_8
            where ref_8.xxxxxxxx /
-- 1909002904
 ref_8.student_id4) as subq_1
        inner join students as ref_9
          left join students3 as ref_10
          on (ref_10.xxxxxxxx <=
-- 404158660
 ref_10.xxxxxxxx)
        on ((subq_1.c7 MOD
-- 1184214677
 ref_10.xxxxxxxx) 
            or ((1=1)))
      inner join (select  
              ref_11.student_id4 as c0, 
              ref_11.ttt as c1
            from 
              students3 as ref_11
            where (ref_11.ttt &&
-- 1330573317
 ref_11.ttt) 
              or ((ref_11.student_id4 is not NULL) 
                or (ref_11.ttt is not NULL))) as subq_2
        right join students3 as ref_12
            right join students as ref_13
            on (ref_12.student_id4 = ref_13.student_id )
          right join students as ref_14
            inner join students as ref_15
                right join students as ref_16
                on (ref_16.student_id3 is NULL)
              right join students3 as ref_17
              on (8 &
-- 752392754
 ref_15.student_id3)
            on (ref_17.student_id4 MOD
-- 1877565100
 ref_17.xxxxxxxx)
          on (ref_14.student_id3 ||
-- 1738110294
 ref_12.xxxxxxxx)
        on (ref_16.student_id &&
-- 2114738097
 ref_16.student_id3)
      on (ref_9.student_id = ref_13.student_id )
    on (ref_6.student_id4 = subq_1.c0 )
where ref_10.ttt >=
-- 255789528
 YEARWEEK
-- 553596803
(
    VALUES
-- 335635625
(
      ref_5.student_id4))