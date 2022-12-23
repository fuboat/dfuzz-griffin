select  
  ref_17.student_id4 as c0, 
  ref_15.xxxxxxxx as c1, 
  ref_18.student_id3 as c2, 
  ref_17.student_id4 as c3, 
  subq_1.c3 as c4, 
  ref_23.student_id3 as c5, 
  ref_17.student_id4 as c6, 
  ref_6.student_id4 as c7, 
  ref_4.student_id4 as c8, 
  73 as c9, 
  ref_14.student_id as c10, 
  ref_4.student_id4 as c11
from 
  (select  
          ref_0.ttt as c0, 
          ref_1.student_id3 as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_1.student_id as c3, 
          ref_1.student_id2 as c4, 
          ref_0.student_id4 as c5, 
          ref_0.student_id4 as c6, 
          ref_0.ttt as c7, 
          ATAN
-- 384370888
(
            ref_0.student_id4,
            ref_0.xxxxxxxx) as c8, 
          ref_1.student_id2 as c9, 
          ref_0.xxxxxxxx as c10, 
          (select ttt from students3)
             as c11
        from 
          students3 as ref_0
            left join students as ref_1
            on (ref_0.student_id4 = ref_1.student_id )
        where ref_0.student_id4 &&
-- 822890675
 ref_0.xxxxxxxx) as subq_0
    right join students as ref_2
            right join students3 as ref_3
            on (ref_3.ttt <>
-- 937370163
 (select student_id from students)
                  )
          right join students3 as ref_4
                inner join students as ref_5
                on (ref_4.xxxxxxxx OR
-- 530498338
 ref_4.xxxxxxxx)
              inner join students3 as ref_6
                right join students as ref_7
                on (ref_6.student_id4 = ref_7.student_id )
              on (ref_5.student_id2 = ref_6.student_id4 )
            left join students as ref_8
                inner join students as ref_9
                on ((select student_id4 from students3)
                       =
-- 846811127
 (select xxxxxxxx from students3)
                      )
              right join students3 as ref_10
              on (ref_10.xxxxxxxx %
-- 1632621729
 ref_10.xxxxxxxx)
            on ((((1<>1)) 
                  or (ref_6.xxxxxxxx XOR
-- 1675518157
 ref_4.xxxxxxxx)) 
                and (ref_4.xxxxxxxx MOD
-- 2016764524
 ref_6.ttt))
          on ((1<>1))
        inner join students as ref_11
          right join students3 as ref_12
                inner join students3 as ref_13
                on (ref_13.student_id4 %
-- 749241873
 ref_13.xxxxxxxx)
              inner join students as ref_14
              on (ref_13.student_id4 = ref_14.student_id )
            left join students3 as ref_15
            on ((ref_12.student_id4 is NULL) 
                or (ref_13.ttt <=
-- 1335354340
 ref_15.ttt))
          on ((ref_13.ttt OR
-- 1874799051
 ref_12.xxxxxxxx) 
              and (ref_11.student_id <
-- 2027907669
 ref_12.xxxxxxxx))
        on ((97 is NULL) 
            or ((1<>1)))
      inner join students3 as ref_16
          inner join students3 as ref_17
                right join students as ref_18
                on (((1<>1)) 
                    and ((ref_17.ttt !=
-- 1957747793
 44) 
                      and ((1=1))))
              inner join students3 as ref_19
                  inner join students3 as ref_20
                  on (ref_20.student_id4 OR
-- 1243439214
 ref_19.student_id4)
                inner join students3 as ref_21
                on (ref_20.student_id4 <=
-- 1590079444
 ref_20.ttt)
              on (ref_21.xxxxxxxx <>
-- 1065103348
 null)
            right join students3 as ref_22
              right join students as ref_23
              on (ref_23.student_id3 MOD
-- 1184214677
 ref_22.xxxxxxxx)
            on (24 %
-- 184803526
 ref_17.student_id4)
          on (ref_19.student_id4 *
-- 1231192379
 ref_19.xxxxxxxx)
        left join (select  
              ref_25.student_id2 as c0, 
              ref_25.student_id as c1, 
              ref_25.student_id3 as c2, 
              ref_26.xxxxxxxx as c3, 
              ref_25.student_id2 as c4, 
              ref_25.student_id as c5, 
              ref_24.student_id as c6
            from 
              students as ref_24
                inner join students as ref_25
                  left join students3 as ref_26
                  on ((ref_25.student_id3 ^
-- 452456682
 ref_26.ttt) 
                      and (ref_26.xxxxxxxx <>
-- 1237379107
 ref_26.ttt))
                on ((select xxxxxxxx from students3)
                       =
-- 1389867269
 ref_24.student_id2)
            where ref_25.student_id2 =
-- 697517721
 ref_26.ttt) as subq_1
        on ((ref_16.ttt %
-- 1059961393
 ref_20.ttt) 
            and (ref_21.ttt is NULL))
      on (ref_19.ttt >=
-- 201690613
 ref_13.ttt)
    on (ref_15.xxxxxxxx XOR
-- 1675518157
 ref_21.xxxxxxxx)
where VALUES
-- 962564682
(
    ref_20.xxxxxxxx) ^
-- 1204275569
 ref_2.student_id2