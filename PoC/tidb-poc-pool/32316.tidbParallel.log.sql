select  
  nullif(subq_2.c2,
    subq_2.c0) as c0, 
  ref_2.student_id4 as c1, 
  ref_10.ttt as c2
from 
  (select  
            ref_1.xxxxxxxx as c0, 
            (select student_id from students)
               as c1, 
            ref_1.ttt as c2
          from 
            students3 as ref_0
              right join students3 as ref_1
              on ((select student_id from students)
                     /
-- 556202568
 ref_1.ttt)
          where (ref_0.ttt is not NULL) 
            and (ref_1.student_id4 ^
-- 657994585
 ref_1.xxxxxxxx)) as subq_0
      left join students3 as ref_2
        inner join (select  
              ref_4.student_id4 as c0, 
              ref_4.ttt as c1, 
              ref_4.xxxxxxxx as c2, 
              ref_3.student_id2 as c3, 
              ref_4.xxxxxxxx as c4
            from 
              students as ref_3
                left join students3 as ref_4
                on (ref_3.student_id3 /
-- 629248671
 ref_4.xxxxxxxx)
            where ref_4.ttt is not NULL) as subq_1
        on (ref_2.ttt = subq_1.c1 )
      on (subq_0.c2 =
-- 1820456432
 ref_2.xxxxxxxx)
    right join (select  
            ref_6.student_id3 as c0, 
            ref_6.student_id3 as c1, 
            ref_5.student_id2 as c2
          from 
            students as ref_5
              inner join students as ref_6
              on (((ref_6.student_id2 is not NULL) 
                    and (ref_6.student_id2 &&
-- 1659510631
 (select xxxxxxxx from students3)
                        )) 
                  or (EXISTS (
                    select  
                        ref_6.student_id2 as c0, 
                        ref_5.student_id3 as c1, 
                        ref_6.student_id as c2
                      from 
                        students as ref_7
                      where (select ttt from students3)
                           OR
-- 1273707662
 null)))
          where ref_6.student_id is not NULL) as subq_2
      left join (select  
              ref_8.student_id4 as c0
            from 
              students3 as ref_8
                inner join students3 as ref_9
                on (ref_8.student_id4 = ref_9.student_id4 )
            where ref_9.student_id4 %
-- 1153000820
 ref_8.xxxxxxxx) as subq_3
        inner join students3 as ref_10
          inner join students3 as ref_11
          on (ref_10.xxxxxxxx = ref_11.xxxxxxxx )
        on (ref_11.ttt ||
-- 65934396
 ref_11.ttt)
      on (ref_11.xxxxxxxx |
-- 1365468160
 null)
    on (subq_1.c3 = subq_2.c0 )
where STR_TO_DATE
-- 1313986754
(
    subq_0.c0,
    ref_2.ttt) *
-- 1589221326
 VALUES
-- 1439046852
(
    subq_1.c4)