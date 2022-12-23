select  
  ref_7.student_id4 as c0, 
  ref_12.student_id3 as c1
from 
  (select  
          ref_2.student_id4 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_1.student_id as c3, 
          ref_0.student_id2 as c4, 
          58 as c5, 
          ref_3.student_id as c6, 
          (select ttt from students3)
             as c7, 
          ref_0.student_id as c8, 
          76 as c9, 
          ref_3.student_id2 as c10, 
          ref_2.student_id4 as c11, 
          ref_1.student_id3 as c12, 
          ref_2.xxxxxxxx as c13, 
          ref_1.student_id as c14, 
          ref_1.student_id2 as c15, 
          ref_2.student_id4 as c16, 
          ref_0.student_id2 as c17, 
          ref_0.student_id3 as c18, 
          ref_0.student_id3 as c19, 
          ref_2.student_id4 as c20, 
          ref_3.student_id2 as c21, 
          ref_3.student_id as c22, 
          ref_3.student_id as c23, 
          ref_1.student_id3 as c24, 
          ref_1.student_id3 as c25, 
          ref_2.ttt as c26, 
          ref_0.student_id as c27
        from 
          students as ref_0
                inner join students as ref_1
                on ((select xxxxxxxx from students3)
                       >
-- 2118810862
 (select xxxxxxxx from students3)
                      )
              inner join students3 as ref_2
              on (ref_0.student_id is NULL)
            inner join students as ref_3
            on (ref_1.student_id3 = ref_3.student_id )
        where ref_2.ttt is NULL) as subq_0
    right join students3 as ref_4
              left join students3 as ref_5
              on (ref_5.student_id4 is NULL)
            right join students as ref_6
            on (ref_4.student_id4 = ref_6.student_id )
          right join students3 as ref_7
              inner join students as ref_8
              on (ref_7.student_id4 = ref_8.student_id )
            inner join students3 as ref_9
            on (ref_8.student_id3 = ref_9.student_id4 )
          on (ref_4.ttt %
-- 382243798
 ref_9.xxxxxxxx)
        left join students3 as ref_10
            right join students3 as ref_11
              inner join students as ref_12
                  inner join students as ref_13
                  on (ref_12.student_id = ref_13.student_id )
                inner join students3 as ref_14
                on (ref_13.student_id2 <
-- 1901266490
 ref_14.ttt)
              on (4 <
-- 1901266490
 ref_14.ttt)
            on (ref_10.student_id4 = ref_11.student_id4 )
          inner join students3 as ref_15
            inner join students3 as ref_16
            on (ref_15.ttt OR
-- 1347413515
 ref_16.student_id4)
          on (ref_16.ttt AND
-- 1814329747
 ref_16.xxxxxxxx)
        on (ref_15.ttt <
-- 1315555161
 ref_14.xxxxxxxx)
      left join students3 as ref_17
      on (ref_5.ttt XOR
-- 1240827211
 ref_14.student_id4)
    on (ref_4.xxxxxxxx <=
-- 615204259
 subq_0.c18)
where ref_13.student_id *
-- 273878895
 VALUES
-- 1489416399
(
    ref_5.ttt)