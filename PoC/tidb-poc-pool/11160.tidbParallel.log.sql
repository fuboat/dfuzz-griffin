select  
  ref_3.xxxxxxxx as c0, 
  case when EXISTS (
      select  
          54 as c0, 
          ref_9.student_id3 as c1, 
          ref_0.student_id as c2, 
          ref_1.student_id3 as c3, 
          ref_6.student_id as c4, 
          ref_9.student_id2 as c5, 
          ref_10.xxxxxxxx as c6, 
          ref_5.student_id as c7, 
          ref_0.student_id2 as c8, 
          79 as c9, 
          ref_10.xxxxxxxx as c10, 
          ref_11.student_id3 as c11, 
          70 as c12, 
          ref_2.xxxxxxxx as c13, 
          ref_4.student_id3 as c14
        from 
          students as ref_9
            right join students3 as ref_10
              inner join students as ref_11
              on (ref_3.ttt /
-- 387346491
 ref_3.xxxxxxxx)
            on ((1<>1))
        where ref_3.ttt is not NULL) then subq_0.c2 else subq_0.c2 end
     as c1, 
  ref_1.student_id as c2, 
  (select student_id3 from students)
     as c3, 
  ref_2.xxxxxxxx as c4, 
  ref_0.student_id2 as c5, 
  ref_0.student_id3 as c6
from 
  students as ref_0
          inner join students as ref_1
            right join students3 as ref_2
              inner join students3 as ref_3
              on (ref_2.student_id4 is NULL)
            on (ref_1.student_id is not NULL)
          on (ref_0.student_id = ref_3.student_id4 )
        right join students as ref_4
        on (ref_2.student_id4 ^
-- 2077211388
 ref_3.student_id4)
      right join students as ref_5
      on (ref_4.student_id %
-- 1424268980
 (select xxxxxxxx from students3)
            )
    inner join students as ref_6
      left join (select  
            ref_8.student_id4 as c0, 
            ref_7.student_id4 as c1, 
            ref_7.student_id4 as c2, 
            ref_7.xxxxxxxx as c3
          from 
            students3 as ref_7
              inner join students3 as ref_8
              on ((ref_7.student_id4 is not NULL) 
                  and (ref_8.xxxxxxxx <>
-- 1662739668
 ref_8.student_id4))
          where ((select student_id4 from students3)
                 !=
-- 35005211
 ref_7.xxxxxxxx) 
            or (null <=
-- 552473416
 ref_7.xxxxxxxx)) as subq_0
      on (19 is not NULL)
    on (ref_3.ttt ^
-- 1930772757
 ref_0.student_id)
where ref_2.student_id4 &
-- 1477171087
 VALUES
-- 686714201
(
    ref_3.ttt)