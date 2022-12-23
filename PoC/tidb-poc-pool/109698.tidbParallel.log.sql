select  
  ref_3.student_id as c0, 
  ref_3.student_id3 as c1
from 
  students3 as ref_0
    left join students3 as ref_1
          inner join students3 as ref_2
          on (ref_1.xxxxxxxx = ref_2.xxxxxxxx )
        inner join students as ref_3
            left join students3 as ref_4
            on (ref_4.xxxxxxxx AND
-- 1679895436
 ref_3.student_id3)
          right join students as ref_5
            inner join students as ref_6
              inner join students as ref_7
                left join students as ref_8
                on (ref_7.student_id3 = ref_8.student_id )
              on (ref_6.student_id = ref_7.student_id )
            on ((select ttt from students3)
                   ^
-- 1152645729
 ref_7.student_id3)
          on (ref_4.xxxxxxxx <>
-- 1943327684
 ref_4.student_id4)
        on (ref_1.xxxxxxxx AND
-- 677870460
 ref_1.xxxxxxxx)
      right join students3 as ref_9
          inner join (select  
                ref_10.xxxxxxxx as c0, 
                ref_10.xxxxxxxx as c1, 
                ref_10.xxxxxxxx as c2, 
                ref_10.xxxxxxxx as c3, 
                ref_10.ttt as c4, 
                ref_10.student_id4 as c5
              from 
                students3 as ref_10
              where ref_10.ttt is not NULL) as subq_0
          on ((select ttt from students3)
                 is NULL)
        inner join students as ref_11
        on (subq_0.c0 OR
-- 318561886
 ref_9.student_id4)
      on (ref_8.student_id is NULL)
    on (ref_0.student_id4 = ref_11.student_id )
where VALUES
-- 2050211136
(
    ref_4.student_id4) >
-- 1896306640
 ref_1.ttt