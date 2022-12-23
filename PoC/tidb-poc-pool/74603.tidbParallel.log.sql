select  
  ref_3.ttt as c0, 
  ref_0.student_id2 as c1
from 
  students as ref_0
      left join students3 as ref_1
            inner join students3 as ref_2
            on (ref_2.xxxxxxxx LIKE
-- 1891431366
 ref_1.student_id4)
          left join students3 as ref_3
            right join students as ref_4
              right join students3 as ref_5
                inner join students as ref_6
                on (ref_5.student_id4 =
-- 897347940
 ref_5.ttt)
              on ((ref_6.student_id2 is NULL) 
                  or ((1=1)))
            on (ref_6.student_id !=
-- 676662454
 ref_4.student_id3)
          on ((ref_4.student_id &&
-- 1011895705
 ref_4.student_id3) 
              and ((ref_1.ttt |
-- 487436217
 ref_5.ttt) 
                or (ref_3.xxxxxxxx OR
-- 2136142742
 (select ttt from students3)
                    )))
        inner join students as ref_7
            inner join students3 as ref_8
            on (ref_8.xxxxxxxx OR
-- 946510393
 ref_8.xxxxxxxx)
          inner join students3 as ref_9
            right join students3 as ref_10
            on (ref_9.student_id4 = ref_10.student_id4 )
          on (ref_8.student_id4 is not NULL)
        on (ref_4.student_id3 = ref_10.student_id4 )
      on (ref_5.ttt %
-- 345392877
 ref_3.xxxxxxxx)
    right join students3 as ref_11
      inner join (select  
            ref_12.ttt as c0, 
            ref_12.xxxxxxxx as c1, 
            ref_12.ttt as c2, 
            ref_12.ttt as c3, 
            ref_12.xxxxxxxx as c4, 
            ref_12.ttt as c5, 
            ref_12.student_id4 as c6, 
            ref_12.student_id4 as c7, 
            ref_12.xxxxxxxx as c8, 
            ref_12.student_id4 as c9, 
            ref_12.xxxxxxxx as c10, 
            ref_12.student_id4 as c11, 
            ref_12.student_id4 as c12, 
            ref_12.ttt as c13, 
            ref_12.xxxxxxxx as c14
          from 
            students3 as ref_12
          where ref_12.ttt <
-- 772935702
 ref_12.xxxxxxxx) as subq_0
      on (subq_0.c11 LIKE
-- 192669635
 subq_0.c0)
    on ((ref_5.ttt is NULL) 
        and ((1=1)))
where VALUES
-- 1233156626
(
    ref_1.xxxxxxxx) ||
-- 820923254
 ref_4.student_id3