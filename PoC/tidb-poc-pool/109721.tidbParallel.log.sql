select  
  ref_7.student_id2 as c0, 
  ref_12.student_id as c1, 
  (select xxxxxxxx from students3)
     as c2, 
  ref_2.ttt as c3
from 
  (select  
          ref_0.student_id3 as c0, 
          47 as c1, 
          ref_0.student_id2 as c2, 
          (select ttt from students3)
             as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id3 as c5
        from 
          students as ref_0
        where ref_0.student_id2 MOD
-- 354683366
 ref_0.student_id3) as subq_0
    left join students3 as ref_1
        inner join students3 as ref_2
          left join students as ref_3
            right join students as ref_4
                inner join students as ref_5
                on (null OR
-- 610090555
 ref_4.student_id2)
              inner join students as ref_6
                right join students as ref_7
                  inner join students3 as ref_8
                  on (ref_8.student_id4 is not NULL)
                on (ref_8.ttt XOR
-- 838452351
 ref_8.student_id4)
              on (ref_8.ttt <
-- 1541665273
 ref_8.ttt)
            on (ref_3.student_id = ref_8.student_id4 )
          on (((ref_8.student_id4 is NULL) 
                or (ref_2.ttt &
-- 388876831
 ref_7.student_id3)) 
              and (ref_4.student_id3 is not NULL))
        on (ref_8.ttt is NULL)
      left join students as ref_9
            inner join students3 as ref_10
            on (ref_10.ttt ^
-- 196233429
 ref_9.student_id)
          left join students as ref_11
            left join students as ref_12
              right join students3 as ref_13
              on ((1=1))
            on ((1=1))
          on (((1=1)) 
              or ((ref_11.student_id *
-- 257543997
 ref_10.ttt) 
                or ((((ref_13.xxxxxxxx AND
-- 476805603
 ref_10.ttt) 
                      or ((ref_10.ttt !=
-- 1513784061
 ref_13.ttt) 
                        and (((1=1)) 
                          and (ref_10.xxxxxxxx is not NULL)))) 
                    or (((1<>1)) 
                      or (ref_10.xxxxxxxx ^
-- 912332231
 ref_9.student_id))) 
                  or (ref_10.xxxxxxxx /
-- 1598466328
 ref_12.student_id))))
        inner join students as ref_14
        on ((1=1))
      on (ref_8.student_id4 XOR
-- 2088655144
 ref_5.student_id3)
    on (subq_0.c4 = ref_7.student_id )
where (ref_1.ttt %
-- 1299024120
 ref_2.ttt) 
  or (VALUES
-- 1433228254
(
      ref_1.xxxxxxxx) !=
-- 397996340
 BIT_LENGTH
-- 1969230359
(
      subq_0.c3))