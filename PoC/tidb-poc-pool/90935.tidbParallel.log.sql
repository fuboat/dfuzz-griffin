select  
  ref_4.student_id4 as c0, 
  ref_4.ttt as c1, 
  ref_5.student_id2 as c2
from 
  (select  
              ref_0.student_id4 as c0, 
              ref_0.xxxxxxxx as c1, 
              ref_0.xxxxxxxx as c2, 
              ref_0.student_id4 as c3, 
              ref_0.student_id4 as c4, 
              ref_0.xxxxxxxx as c5, 
              ref_0.xxxxxxxx as c6, 
              ref_0.xxxxxxxx as c7, 
              ref_0.xxxxxxxx as c8, 
              ref_0.xxxxxxxx as c9, 
              ref_0.student_id4 as c10, 
              ref_0.student_id4 as c11, 
              ref_0.student_id4 as c12, 
              ref_0.xxxxxxxx as c13, 
              ref_0.xxxxxxxx as c14, 
              ref_0.ttt as c15, 
              ref_0.ttt as c16, 
              ref_0.ttt as c17, 
              ref_0.student_id4 as c18, 
              ref_0.student_id4 as c19
            from 
              students3 as ref_0
            where (ref_0.ttt ^
-- 495169080
 ref_0.student_id4) 
              or (ref_0.ttt AND
-- 533484833
 ref_0.xxxxxxxx)) as subq_0
        left join students3 as ref_1
          inner join students as ref_2
          on (ref_1.ttt !=
-- 1428800553
 ref_1.xxxxxxxx)
        on (subq_0.c19 = ref_1.student_id4 )
      left join (select  
              ref_3.student_id4 as c0, 
              ref_3.ttt as c1, 
              (select student_id from students)
                 as c2, 
              ref_3.xxxxxxxx as c3, 
              ref_3.ttt as c4, 
              ref_3.xxxxxxxx as c5, 
              ref_3.student_id4 as c6, 
              41 as c7, 
              ref_3.xxxxxxxx as c8, 
              ref_3.xxxxxxxx as c9
            from 
              students3 as ref_3
            where ref_3.xxxxxxxx >
-- 328958449
 ref_3.xxxxxxxx) as subq_1
        inner join students3 as ref_4
                left join students as ref_5
                on (ref_5.student_id3 is NULL)
              left join students3 as ref_6
              on (ref_5.student_id2 = ref_6.student_id4 )
            inner join students as ref_7
            on ((1<>1))
          left join students3 as ref_8
            right join students3 as ref_9
              left join students as ref_10
              on (ref_9.student_id4 <>
-- 1411681975
 ref_9.ttt)
            on (ref_8.ttt %
-- 373347640
 ref_8.ttt)
          on (ref_8.xxxxxxxx XOR
-- 1894120867
 ref_8.xxxxxxxx)
        on (subq_1.c1 = ref_8.ttt )
      on ((select student_id2 from students)
             is NULL)
    right join students as ref_11
    on (ref_9.student_id4 = ref_11.student_id )
where (78 >
-- 1883016110
 VALUES
-- 928939951
(
      ref_6.xxxxxxxx)) 
  or ((select student_id from students)
       &
-- 81243750
 subq_0.c12)