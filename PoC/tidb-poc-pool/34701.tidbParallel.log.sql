select  
  ref_21.xxxxxxxx as c0, 
  subq_1.c7 as c1
from 
  students as ref_0
                  inner join students as ref_1
                  on (((1<>1)) 
                      and ((((null >
-- 2123100731
 ref_0.student_id) 
                            or (ref_1.student_id is not NULL)) 
                          and ((ref_0.student_id XOR
-- 495169080
 ref_0.student_id2) 
                            or (((((select xxxxxxxx from students3)
                                       LIKE
-- 1326254146
 null) 
                                  or (null <
-- 896179453
 ref_1.student_id2)) 
                                or (ref_0.student_id is NULL)) 
                              or ((select xxxxxxxx from students3)
                                   LIKE
-- 1870359979
 (select ttt from students3)
                                  )))) 
                        and (null ||
-- 1247655423
 ref_0.student_id2)))
                right join students3 as ref_2
                on (ref_1.student_id3 = ref_2.student_id4 )
              left join students3 as ref_3
              on (ref_3.xxxxxxxx is not NULL)
            inner join students3 as ref_4
                left join students as ref_5
                on (((ref_4.ttt LIKE
-- 461669460
 ref_4.xxxxxxxx) 
                      and (ref_5.student_id2 is NULL)) 
                    and (ref_5.student_id3 is NULL))
              right join students3 as ref_6
              on (ref_5.student_id2 LIKE
-- 494106348
 ref_6.student_id4)
            on (ref_1.student_id2 is not NULL)
          right join students as ref_7
          on (ref_6.student_id4 >=
-- 557867750
 ref_3.xxxxxxxx)
        right join (select  
              ref_8.student_id2 as c0
            from 
              students as ref_8
            where ref_8.student_id2 =
-- 691276274
 (select ttt from students3)
                ) as subq_0
        on (ref_7.student_id3 >
-- 78804478
 (select xxxxxxxx from students3)
              )
      inner join (select  
              ref_9.student_id as c0, 
              ref_9.student_id2 as c1, 
              ref_9.student_id2 as c2, 
              11 as c3, 
              ref_9.student_id2 as c4, 
              ref_9.student_id2 as c5, 
              ref_9.student_id3 as c6, 
              (select student_id from students)
                 as c7
            from 
              students as ref_9
            where (select ttt from students3)
                 MOD
-- 652055793
 null) as subq_1
        left join students3 as ref_10
              right join students3 as ref_11
              on (ref_11.xxxxxxxx &
-- 720770326
 ref_11.xxxxxxxx)
            left join students as ref_12
            on (ref_11.xxxxxxxx |
-- 1590713053
 ref_12.student_id)
          right join students as ref_13
          on (ref_10.xxxxxxxx OR
-- 2074374581
 ref_13.student_id3)
        on ((1=1))
      on (ref_6.ttt >
-- 1006738678
 ref_4.xxxxxxxx)
    inner join students3 as ref_14
        inner join students as ref_15
              inner join students3 as ref_16
              on (ref_15.student_id *
-- 2033279397
 null)
            inner join students as ref_17
                right join students as ref_18
                on ((select xxxxxxxx from students3)
                       &&
-- 535855657
 (select xxxxxxxx from students3)
                      )
              inner join students3 as ref_19
              on (ref_17.student_id3 = ref_19.student_id4 )
            on ((ref_19.ttt >=
-- 1654017501
 ref_16.xxxxxxxx) 
                or ((ref_16.ttt XOR
-- 1722900352
 ref_19.ttt) 
                  and (ref_17.student_id is NULL)))
          inner join students as ref_20
            left join students3 as ref_21
              left join students3 as ref_22
              on (ref_22.ttt /
-- 1148830593
 ref_22.xxxxxxxx)
            on (ref_20.student_id = ref_21.student_id4 )
          on ((1=1))
        on ((ref_19.ttt <=
-- 1485039129
 ref_19.xxxxxxxx) 
            and ((ref_16.xxxxxxxx <
-- 1749024605
 ref_22.ttt) 
              and (ref_22.xxxxxxxx is not NULL)))
      left join (select  
            ref_23.student_id4 as c0, 
            ref_23.student_id4 as c1, 
            ref_23.student_id4 as c2, 
            ref_23.student_id4 as c3, 
            ref_23.student_id4 as c4, 
            ref_23.xxxxxxxx as c5, 
            ref_23.xxxxxxxx as c6, 
            33 as c7, 
            ref_23.ttt as c8, 
            ref_23.xxxxxxxx as c9, 
            ref_23.xxxxxxxx as c10, 
            ref_23.student_id4 as c11, 
            ref_23.xxxxxxxx as c12, 
            ref_23.xxxxxxxx as c13, 
            ref_23.ttt as c14
          from 
            students3 as ref_23
          where ref_23.ttt is not NULL) as subq_2
      on (((1<>1)) 
          or (ref_19.student_id4 >
-- 78804478
 ref_16.xxxxxxxx))
    on (repeat
-- 1607502745
(
          ref_19.xxxxxxxx,
          ref_22.ttt) is not NULL)
where (VALUES
-- 915427417
(
      ref_2.ttt) XOR
-- 791018654
 ref_3.ttt) 
  and ((ref_19.ttt <
-- 896179453
 (select student_id from students)
        ) 
    and (subq_1.c2 is NULL))