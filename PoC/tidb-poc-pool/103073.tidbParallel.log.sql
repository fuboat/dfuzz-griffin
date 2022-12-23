select  
  ref_4.student_id3 as c0, 
  ref_5.student_id2 as c1, 
  subq_1.c4 as c2, 
  case when subq_0.c5 &
-- 1036140795
 subq_0.c1 then subq_1.c2 else subq_1.c2 end
     as c3, 
  ref_4.student_id3 as c4, 
  subq_1.c4 as c5, 
  TIMESTAMP
-- 1818982353
(
    subq_1.c2) as c6, 
  nullif(ref_5.student_id,
    power
-- 1399689571
(
      subq_1.c0,
      nullif(subq_0.c4,
        subq_0.c0))) as c7, 
  subq_0.c2 as c8
from 
  (select  
          ref_0.ttt as c0, 
          46 as c1, 
          ref_0.ttt as c2, 
          ref_0.student_id4 as c3, 
          ref_0.ttt as c4, 
          CHAR
-- 1450238957
(
            ref_0.ttt,
            ref_0.ttt) as c5, 
          ref_1.student_id2 as c6, 
          ref_1.student_id3 as c7, 
          ref_1.student_id2 as c8
        from 
          students3 as ref_0
            inner join students as ref_1
            on ((1=1))
        where ref_1.student_id2 &
-- 752392754
 ref_1.student_id3) as subq_0
    right join (select  
            ref_2.student_id4 as c0, 
            ref_3.student_id4 as c1, 
            ref_3.ttt as c2, 
            ref_3.student_id4 as c3, 
            ref_2.ttt as c4, 
            ref_2.student_id4 as c5
          from 
            students3 as ref_2
              left join students3 as ref_3
              on ((select student_id from students)
                     <
-- 933110197
 ref_3.xxxxxxxx)
          where ref_2.student_id4 !=
-- 35005211
 ref_2.xxxxxxxx) as subq_1
      inner join students as ref_4
          inner join students as ref_5
          on (ref_4.student_id2 = ref_5.student_id )
        right join (select  
              ref_6.student_id4 as c0, 
              ref_6.ttt as c1, 
              ref_6.ttt as c2
            from 
              students3 as ref_6
            where (ref_6.ttt >
-- 700108581
 (select xxxxxxxx from students3)
                  ) 
              and (ref_6.student_id4 <>
-- 437116466
 ref_6.ttt)) as subq_2
        on (subq_2.c1 AND
-- 1315209188
 (select xxxxxxxx from students3)
              )
      on (subq_1.c5 !=
-- 1365180540
 subq_1.c1)
    on (subq_0.c5 &&
-- 498777856
 subq_2.c2)
where subq_0.c4 LIKE
-- 1543755629
 VALUES
-- 1118520168
(
    subq_0.c5)