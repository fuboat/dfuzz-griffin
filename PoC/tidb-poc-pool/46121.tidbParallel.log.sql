select  
  ref_16.student_id3 as c0
from 
  students3 as ref_0
            inner join students3 as ref_1
                right join students as ref_2
                  inner join students as ref_3
                  on ((select ttt from students3)
                         XOR
-- 1983228458
 ref_3.student_id)
                on (ref_1.student_id4 = ref_3.student_id )
              left join students3 as ref_4
              on (50 ^
-- 521035021
 ref_2.student_id2)
            on (ref_4.xxxxxxxx <>
-- 1057467587
 ref_4.xxxxxxxx)
          inner join students3 as ref_5
          on ((EXISTS (
                select  
                    ref_6.student_id4 as c0, 
                    ref_6.xxxxxxxx as c1, 
                    ref_4.xxxxxxxx as c2
                  from 
                    students3 as ref_6
                  where (1=1))) 
              and (ref_2.student_id3 is not NULL))
        right join students3 as ref_7
                inner join students as ref_8
                  inner join students3 as ref_9
                  on (ref_9.ttt &&
-- 593209441
 ref_9.xxxxxxxx)
                on (ref_7.ttt |
-- 1985433483
 (select xxxxxxxx from students3)
                      )
              right join students3 as ref_10
                left join students as ref_11
                on (ref_11.student_id %
-- 137806862
 ref_10.xxxxxxxx)
              on ((select ttt from students3)
                     MOD
-- 500618996
 ref_9.xxxxxxxx)
            left join students3 as ref_12
                left join students3 as ref_13
                on ((EXISTS (
                      select  
                          (select xxxxxxxx from students3)
                             as c0, 
                          ref_13.ttt as c1, 
                          ref_12.xxxxxxxx as c2, 
                          ref_12.student_id4 as c3, 
                          ref_14.student_id3 as c4, 
                          ref_12.ttt as c5, 
                          ref_14.student_id2 as c6, 
                          ref_12.xxxxxxxx as c7, 
                          ref_13.xxxxxxxx as c8, 
                          ref_12.ttt as c9, 
                          ref_14.student_id as c10, 
                          ref_12.xxxxxxxx as c11, 
                          ref_14.student_id2 as c12
                        from 
                          students as ref_14
                        where ref_14.student_id is not NULL)) 
                    and (ref_12.ttt MOD
-- 1866000081
 16))
              left join students3 as ref_15
              on (ref_12.student_id4 = ref_15.student_id4 )
            on (ref_10.ttt is NULL)
          inner join students as ref_16
              inner join students as ref_17
              on (ref_16.student_id3 is not NULL)
            inner join students as ref_18
                left join students3 as ref_19
                on (ref_19.ttt XOR
-- 478034945
 ref_19.ttt)
              right join students as ref_20
              on (ref_19.student_id4 = ref_20.student_id )
            on (ref_19.ttt &&
-- 660260756
 ref_16.student_id3)
          on (ref_10.student_id4 = ref_17.student_id )
        on (ref_19.ttt is not NULL)
      left join (select  
            ref_21.xxxxxxxx as c0, 
            ref_21.xxxxxxxx as c1, 
            (select student_id3 from students)
               as c2, 
            ref_21.xxxxxxxx as c3, 
            ref_21.xxxxxxxx as c4, 
            ref_21.ttt as c5, 
            66 as c6, 
            ref_21.ttt as c7, 
            ref_21.ttt as c8, 
            ref_21.xxxxxxxx as c9, 
            ref_21.ttt as c10, 
            ref_21.student_id4 as c11, 
            ref_21.student_id4 as c12, 
            ref_21.xxxxxxxx as c13, 
            ref_21.student_id4 as c14
          from 
            students3 as ref_21
          where (select ttt from students3)
               >=
-- 1137949908
 ref_21.xxxxxxxx) as subq_0
      on (ref_7.ttt !=
-- 596516649
 ref_4.xxxxxxxx)
    inner join students as ref_22
        left join students as ref_23
        on (ref_22.student_id3 = ref_23.student_id )
      inner join (select  
            ref_24.student_id2 as c0, 
            ref_24.student_id2 as c1, 
            ref_24.student_id3 as c2, 
            ref_24.student_id2 as c3
          from 
            students as ref_24
          where (1<>1)) as subq_1
      on (null *
-- 387346491
 null)
    on (subq_0.c10 ^
-- 1302539390
 MAKEDATE
-- 1300595513
(
          ref_11.student_id2,
          ref_17.student_id3))
where ref_0.xxxxxxxx >=
-- 624549797
 VALUES
-- 1778818446
(
    ref_4.xxxxxxxx)