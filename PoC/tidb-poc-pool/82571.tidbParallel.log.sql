select  
  ref_5.student_id as c0, 
  subq_0.c15 as c1
from 
  (select  
          ref_3.student_id2 as c0, 
          ref_3.student_id2 as c1, 
          ref_2.student_id4 as c2, 
          ref_2.xxxxxxxx as c3, 
          ref_0.student_id as c4, 
          ref_2.ttt as c5, 
          80 as c6, 
          ref_1.xxxxxxxx as c7, 
          ref_3.student_id as c8, 
          ref_3.student_id as c9, 
          ref_4.xxxxxxxx as c10, 
          ref_2.xxxxxxxx as c11, 
          ref_3.student_id as c12, 
          ref_1.ttt as c13, 
          ref_3.student_id as c14, 
          ref_3.student_id as c15, 
          ref_2.ttt as c16, 
          ref_4.student_id4 as c17, 
          ref_0.student_id as c18, 
          ref_2.ttt as c19
        from 
          students as ref_0
              right join students3 as ref_1
              on ((ref_1.xxxxxxxx AND
-- 1752367198
 ref_1.xxxxxxxx) 
                  or ((1=1)))
            left join students3 as ref_2
                left join students as ref_3
                on (ref_3.student_id3 XOR
-- 2055825325
 ref_2.xxxxxxxx)
              inner join students3 as ref_4
              on ((ref_3.student_id is not NULL) 
                  or (ref_2.ttt |
-- 726857769
 ref_2.xxxxxxxx))
            on ((1=1))
        where ref_1.ttt /
-- 1952822940
 ref_3.student_id2) as subq_0
    left join students as ref_5
    on (subq_0.c1 = ref_5.student_id )
where PERIOD_DIFF
-- 738112818
(
    subq_0.c11,
    subq_0.c3) &&
-- 1077829877
 case when VALUES
-- 2133971114
(
        subq_0.c12) is NULL then subq_0.c16 else subq_0.c16 end
    