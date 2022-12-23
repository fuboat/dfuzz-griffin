select  
  nullif(ref_10.student_id2,
    ref_13.student_id) as c0, 
  ref_2.xxxxxxxx as c1
from 
  (select  
                (select student_id from students)
                   as c0, 
                ref_0.xxxxxxxx as c1, 
                ref_0.xxxxxxxx as c2, 
                ref_0.xxxxxxxx as c3, 
                ref_0.student_id4 as c4, 
                ref_0.student_id4 as c5, 
                ref_0.ttt as c6, 
                ref_0.ttt as c7, 
                ref_0.student_id4 as c8, 
                37 as c9
              from 
                students3 as ref_0
              where ref_0.xxxxxxxx !=
-- 1315634022
 ref_0.xxxxxxxx) as subq_0
          right join students3 as ref_1
              inner join students3 as ref_2
                right join students3 as ref_3
                on (ref_2.xxxxxxxx OR
-- 1745790417
 ref_2.xxxxxxxx)
              on (ref_1.ttt = ref_3.ttt )
            left join students3 as ref_4
            on (ref_1.ttt <>
-- 1642548899
 ref_2.student_id4)
          on (ref_3.ttt ^
-- 1026413173
 (select student_id from students)
                )
        right join students as ref_5
            inner join students3 as ref_6
            on ((ref_6.ttt &
-- 939819582
 ref_6.ttt) 
                or (ref_6.xxxxxxxx is not NULL))
          right join students3 as ref_7
          on (ref_6.xxxxxxxx LIKE
-- 12260289
 ref_6.ttt)
        on (subq_0.c6 <=
-- 745425661
 subq_0.c8)
      inner join students as ref_8
            left join students as ref_9
                inner join students as ref_10
                on ((1=1))
              inner join students as ref_11
              on (null <
-- 1450573622
 ref_9.student_id2)
            on (ref_8.student_id = ref_11.student_id )
          inner join students as ref_12
          on (ref_9.student_id2 *
-- 990892921
 ref_8.student_id3)
        inner join students as ref_13
          inner join students as ref_14
          on (null <
-- 480298490
 null)
        on (null =
-- 570073850
 null)
      on ((((1=1)) 
            or ((1=1))) 
          or (subq_0.c6 &&
-- 959997301
 ref_8.student_id2))
    right join (select  
            ref_15.student_id3 as c0
          from 
            students as ref_15
          where (1=1)) as subq_1
      right join (select  
            ref_17.xxxxxxxx as c0
          from 
            students as ref_16
              inner join students3 as ref_17
              on (ref_16.student_id &&
-- 1947346619
 ref_17.ttt)
          where ref_17.ttt <
-- 480298490
 ref_17.xxxxxxxx) as subq_2
      on (EXISTS (
          select  
              ref_18.student_id4 as c0
            from 
              students3 as ref_18
                left join students as ref_19
                on ((1=1))
            where ref_18.ttt !=
-- 1804289383
 ref_18.ttt))
    on (VALUES
-- 925357509
(
          ref_9.student_id) &
-- 939819582
 ref_4.ttt)
where ref_6.ttt AND
-- 661761152
 subq_0.c1