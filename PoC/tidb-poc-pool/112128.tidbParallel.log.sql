select  
  DEGREES
-- 957205263
(
    ref_2.ttt) as c0
from 
  students3 as ref_0
              inner join students as ref_1
                right join students3 as ref_2
                on (ref_2.ttt <
-- 1813800446
 ref_2.xxxxxxxx)
              on ((1=1))
            left join students3 as ref_3
            on (ref_2.ttt = ref_3.ttt )
          inner join students as ref_4
              inner join students3 as ref_5
              on ((ref_5.ttt %
-- 540672475
 null) 
                  or (ref_5.xxxxxxxx is not NULL))
            inner join students3 as ref_6
            on (ref_6.xxxxxxxx <=
-- 250786360
 ref_5.xxxxxxxx)
          on ((ref_2.ttt <
-- 1419392574
 ref_0.ttt) 
              or (ref_3.xxxxxxxx MOD
-- 1684062223
 (select student_id from students)
                  ))
        left join students as ref_7
              inner join students as ref_8
              on (ref_7.student_id <=
-- 164136554
 (select ttt from students3)
                    )
            inner join students as ref_9
            on ((1<>1))
          right join students as ref_10
                left join students3 as ref_11
                on ((((1<>1)) 
                      and ((1=1))) 
                    or (ref_11.ttt >
-- 2107830682
 76))
              right join students as ref_12
              on (ref_11.student_id4 = ref_12.student_id )
            inner join students as ref_13
            on ((ref_13.student_id &
-- 76556243
 (select student_id from students)
                    ) 
                and (18 is NULL))
          on ((1=1))
        on (ref_0.xxxxxxxx LIKE
-- 157734505
 ref_7.student_id3)
      inner join (select  
            ref_15.student_id as c0, 
            ref_15.student_id2 as c1, 
            ref_16.student_id3 as c2, 
            ref_16.student_id2 as c3
          from 
            students as ref_14
                inner join students as ref_15
                on (ref_15.student_id3 %
-- 2065051334
 (select ttt from students3)
                      )
              left join students as ref_16
                right join students3 as ref_17
                on ((ref_17.ttt >=
-- 849416753
 ref_17.xxxxxxxx) 
                    or (ref_17.xxxxxxxx &
-- 589714786
 ref_17.ttt))
              on (ref_17.ttt MOD
-- 196733495
 ref_17.ttt)
          where EXISTS (
            select  
                ref_14.student_id2 as c0, 
                ref_15.student_id2 as c1
              from 
                students3 as ref_18
              where ref_15.student_id3 ^
-- 1501151446
 ref_17.xxxxxxxx)) as subq_0
      on (ref_5.xxxxxxxx <
-- 996689980
 ref_6.student_id4)
    left join students as ref_19
        inner join students as ref_20
            left join students3 as ref_21
            on (ref_20.student_id is not NULL)
          inner join students3 as ref_22
            inner join students as ref_23
            on (ref_22.student_id4 = ref_23.student_id )
          on (ref_22.xxxxxxxx /
-- 1598466328
 (select xxxxxxxx from students3)
                )
        on ((1=1))
      left join students as ref_24
              inner join students3 as ref_25
              on (((1=1)) 
                  and (ref_25.ttt OR
-- 1351715685
 ref_25.xxxxxxxx))
            left join students as ref_26
              inner join students3 as ref_27
              on (ref_26.student_id2 = ref_27.student_id4 )
            on (((ref_27.student_id4 is NULL) 
                  or (ref_26.student_id =
-- 1681614270
 ref_25.xxxxxxxx)) 
                and ((select xxxxxxxx from students3)
                     /
-- 1598466328
 ref_25.xxxxxxxx))
          right join students3 as ref_28
          on (((1=1)) 
              and (ref_28.student_id4 !=
-- 676662454
 ref_25.student_id4))
        inner join students as ref_29
          inner join students as ref_30
          on (ref_29.student_id3 = ref_30.student_id )
        on ((ref_25.student_id4 LIKE
-- 249390406
 (select student_id4 from students3)
                ) 
            or (ref_25.xxxxxxxx /
-- 1651232027
 ref_28.ttt))
      on (ref_21.xxxxxxxx %
-- 318513885
 SHA1
-- 204020294
(
            ref_27.ttt))
    on ((((ref_25.ttt >
-- 1292242700
 ref_0.ttt) 
            and (ref_19.student_id2 %
-- 1208507882
 ref_3.xxxxxxxx)) 
          or (ref_28.student_id4 MOD
-- 1755649752
 ref_8.student_id)) 
        and (ref_27.xxxxxxxx <=
-- 1993429385
 ref_10.student_id2))
where case when VALUES
-- 787462801
(
        ref_2.ttt) &&
-- 1960539718
 ref_28.ttt then ref_25.ttt else ref_25.ttt end
     &
-- 1465865002
 ref_28.ttt