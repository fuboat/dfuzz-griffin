select  
  ref_0.student_id3 as c0
from 
  students as ref_0
          right join students3 as ref_1
          on (ref_1.ttt <=
-- 1369321801
 ref_1.ttt)
        inner join students3 as ref_2
        on ((ref_0.student_id3 is NULL) 
            and (null &
-- 610515434
 ref_0.student_id3))
      right join (select  
            ref_3.xxxxxxxx as c0, 
            ref_3.student_id4 as c1, 
            51 as c2
          from 
            students3 as ref_3
          where (((select student_id from students)
                   =
-- 555996658
 ref_3.student_id4) 
              or (EXISTS (
                select  
                    ref_4.xxxxxxxx as c0, 
                    ref_3.student_id4 as c1, 
                    ref_4.student_id4 as c2, 
                    ref_4.student_id4 as c3, 
                    ref_3.ttt as c4, 
                    ref_4.xxxxxxxx as c5, 
                    ref_4.ttt as c6, 
                    ref_4.xxxxxxxx as c7, 
                    ref_3.ttt as c8, 
                    ref_4.student_id4 as c9, 
                    ref_4.ttt as c10, 
                    ref_3.student_id4 as c11, 
                    ref_4.student_id4 as c12, 
                    ref_4.student_id4 as c13, 
                    ref_4.ttt as c14, 
                    ref_3.ttt as c15
                  from 
                    students3 as ref_4
                  where (ref_4.ttt ||
-- 1421186593
 ref_4.xxxxxxxx) 
                    and (ref_4.student_id4 >
-- 1682085273
 ref_4.student_id4)))) 
            and (ref_3.student_id4 &
-- 1411549676
 (select xxxxxxxx from students3)
                )) as subq_0
      on (ref_1.ttt OR
-- 1426819080
 (select ttt from students3)
            )
    inner join students as ref_5
        inner join students as ref_6
                  inner join students as ref_7
                  on (EXISTS (
                      select  
                          ref_8.student_id as c0, 
                          ref_7.student_id as c1, 
                          85 as c2, 
                          ref_6.student_id3 as c3, 
                          (select student_id2 from students)
                             as c4, 
                          ref_6.student_id3 as c5
                        from 
                          students as ref_8
                        where (1=1)))
                inner join students3 as ref_9
                on (ref_9.xxxxxxxx >=
-- 739273303
 ref_9.xxxxxxxx)
              left join students3 as ref_10
                left join students as ref_11
                on (ref_10.student_id4 >=
-- 1309383303
 55)
              on (ref_6.student_id2 >
-- 1682085273
 ref_6.student_id)
            right join students as ref_12
              inner join students3 as ref_13
                  left join students as ref_14
                  on (ref_13.student_id4 = ref_14.student_id )
                right join students as ref_15
                on (((ref_14.student_id2 is not NULL) 
                      and (ref_13.xxxxxxxx <>
-- 1057467587
 ref_13.xxxxxxxx)) 
                    and (ref_13.xxxxxxxx /
-- 1432114613
 ref_13.ttt))
              on (ref_12.student_id = ref_13.student_id4 )
            on (((ref_12.student_id is NULL) 
                  or (ref_13.xxxxxxxx <
-- 502278611
 (select ttt from students3)
                      )) 
                or (ref_10.ttt XOR
-- 1826620483
 ref_9.xxxxxxxx))
          left join students as ref_16
          on (ref_10.xxxxxxxx <
-- 87755422
 ref_9.xxxxxxxx)
        on (ref_5.student_id2 = ref_9.student_id4 )
      right join students3 as ref_17
            right join students3 as ref_18
            on (((1=1)) 
                or ((ref_17.student_id4 ||
-- 1388803074
 ref_18.ttt) 
                  or (ref_18.xxxxxxxx MOD
-- 358532290
 ref_18.xxxxxxxx)))
          right join students as ref_19
          on (ref_17.student_id4 = ref_19.student_id )
        inner join students as ref_20
        on ((1<>1))
      on ((select student_id4 from students3)
             >=
-- 501772890
 ref_10.xxxxxxxx)
    on (case when ref_10.ttt <>
-- 1472713773
 ref_14.student_id then ref_19.student_id2 else ref_19.student_id2 end
           >=
-- 1309383303
 ref_19.student_id3)
where ref_1.xxxxxxxx >
-- 648031326
 VALUES
-- 311524657
(
    subq_0.c0)