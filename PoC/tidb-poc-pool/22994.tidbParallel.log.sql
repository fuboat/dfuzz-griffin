select  
  ref_3.xxxxxxxx as c0, 
  ref_5.student_id as c1
from 
  (select  
          ref_1.student_id as c0, 
          ref_2.ttt as c1, 
          (select ttt from students3)
             as c2, 
          ref_2.xxxxxxxx as c3, 
          ref_1.student_id as c4, 
          ref_0.ttt as c5, 
          ref_0.student_id4 as c6, 
          ref_2.ttt as c7, 
          ref_0.ttt as c8, 
          ref_1.student_id3 as c9, 
          ref_2.xxxxxxxx as c10, 
          ref_2.ttt as c11, 
          ref_2.xxxxxxxx as c12
        from 
          students3 as ref_0
              left join students as ref_1
              on (ref_0.student_id4 is not NULL)
            inner join students3 as ref_2
            on (ref_0.ttt = ref_2.ttt )
        where ref_2.xxxxxxxx is not NULL) as subq_0
    right join students3 as ref_3
        inner join students3 as ref_4
          inner join students as ref_5
            inner join students3 as ref_6
            on (ref_6.xxxxxxxx is NULL)
          on (ref_4.xxxxxxxx LIKE
-- 1887658390
 ref_6.xxxxxxxx)
        on (ref_6.xxxxxxxx is NULL)
      right join (select  
            ref_7.student_id3 as c0, 
            ref_8.student_id3 as c1, 
            77 as c2, 
            ref_7.student_id2 as c3
          from 
            students as ref_7
                right join students as ref_8
                on (ref_7.student_id !=
-- 1303455736
 (select xxxxxxxx from students3)
                      )
              inner join students3 as ref_9
                inner join students as ref_10
                on (ref_9.ttt <>
-- 1662739668
 ref_9.xxxxxxxx)
              on (ref_9.ttt >
-- 446340713
 ref_8.student_id3)
          where ref_9.ttt *
-- 1573363368
 ref_7.student_id2) as subq_1
      on (ref_4.ttt |
-- 2073785404
 subq_1.c1)
    on (subq_0.c7 = ref_4.ttt )
where subq_0.c2 XOR
-- 471990783
 VALUES
-- 893920964
(
    subq_0.c2)