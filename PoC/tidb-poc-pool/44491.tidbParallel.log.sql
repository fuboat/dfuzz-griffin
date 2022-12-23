select  
  ref_6.student_id4 as c0, 
  ref_1.student_id3 as c1, 
  ref_1.student_id2 as c2, 
  ref_0.xxxxxxxx as c3
from 
  students3 as ref_0
        inner join students as ref_1
        on (ref_0.student_id4 = ref_1.student_id )
      left join students3 as ref_2
            inner join students as ref_3
              inner join students3 as ref_4
                inner join students3 as ref_5
                on (ref_5.xxxxxxxx &
-- 671263992
 ref_4.xxxxxxxx)
              on (ref_3.student_id3 &&
-- 2072424215
 null)
            on (ref_3.student_id3 is not NULL)
          left join students3 as ref_6
          on ((1=1))
        inner join students as ref_7
        on (ref_5.ttt AND
-- 952871038
 ref_6.ttt)
      on ((select student_id2 from students)
             is NULL)
    inner join (select  
          ref_11.student_id4 as c0, 
          ref_13.ttt as c1, 
          ref_14.ttt as c2, 
          ref_10.ttt as c3, 
          ref_11.ttt as c4, 
          ref_14.ttt as c5, 
          ref_12.xxxxxxxx as c6, 
          ref_9.xxxxxxxx as c7, 
          (select student_id2 from students)
             as c8, 
          ref_14.student_id4 as c9, 
          14 as c10, 
          ref_10.xxxxxxxx as c11
        from 
          students3 as ref_8
                inner join students3 as ref_9
                  left join students3 as ref_10
                  on ((select student_id from students)
                         ^
-- 724488510
 ref_9.student_id4)
                on (ref_8.xxxxxxxx <=
-- 1678844003
 ref_9.ttt)
              right join students3 as ref_11
              on (ref_8.student_id4 !=
-- 794571027
 93)
            inner join students3 as ref_12
              left join students3 as ref_13
                right join students3 as ref_14
                on (ref_14.xxxxxxxx &&
-- 179372938
 ref_13.xxxxxxxx)
              on (ref_13.ttt ^
-- 812544342
 ref_14.ttt)
            on (ref_12.xxxxxxxx ^
-- 1919075036
 ref_14.student_id4)
        where (1=1)) as subq_0
    on (ref_1.student_id2 AND
-- 1108854188
 subq_0.c11)
where VALUES
-- 1510949368
(
    subq_0.c5) =
-- 2067590699
 subq_0.c7