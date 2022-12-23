select  
  47 as c0, 
  subq_1.c3 as c1, 
  ref_10.student_id4 as c2, 
  ref_8.ttt as c3, 
  coalesce(ref_6.student_id3,
    ref_9.student_id3) as c4, 
  ref_12.student_id4 as c5, 
  ref_8.xxxxxxxx as c6, 
  ref_3.xxxxxxxx as c7, 
  ref_11.ttt as c8, 
  ref_11.ttt as c9
from 
  (select  
            ref_0.student_id4 as c0
          from 
            students3 as ref_0
          where ref_0.xxxxxxxx %
-- 982906996
 ref_0.ttt) as subq_0
      left join students as ref_1
            inner join students3 as ref_2
            on (ref_2.xxxxxxxx MOD
-- 1369602726
 ref_2.xxxxxxxx)
          right join students3 as ref_3
              inner join students as ref_4
                inner join students3 as ref_5
                on ((ref_5.xxxxxxxx is NULL) 
                    or (ref_4.student_id3 is not NULL))
              on (ref_5.ttt |
-- 1605539862
 ref_5.xxxxxxxx)
            left join students as ref_6
              right join students3 as ref_7
              on (ref_7.ttt &&
-- 1892066601
 ref_7.ttt)
            on ((ref_7.student_id4 is not NULL) 
                or (ref_5.ttt &&
-- 660260756
 null))
          on ((1<>1))
        inner join students3 as ref_8
          left join students as ref_9
          on (ref_8.student_id4 !=
-- 783368690
 ref_8.ttt)
        on (ref_8.ttt <=
-- 1335354340
 ref_5.ttt)
      on ((1=1))
    right join students3 as ref_10
          inner join students3 as ref_11
                  inner join students3 as ref_12
                  on (ref_11.xxxxxxxx = ref_12.xxxxxxxx )
                left join students as ref_13
                on ((1<>1))
              inner join students3 as ref_14
              on (ref_13.student_id3 !=
-- 35005211
 ref_11.xxxxxxxx)
            inner join students3 as ref_15
                  right join students3 as ref_16
                  on (ref_16.xxxxxxxx OR
-- 37487770
 ref_15.xxxxxxxx)
                right join students3 as ref_17
                on (null XOR
-- 1943003493
 ref_17.xxxxxxxx)
              right join students as ref_18
              on (ref_15.xxxxxxxx !=
-- 1315634022
 null)
            on (ref_16.ttt |
-- 1605539862
 ref_16.xxxxxxxx)
          on (EXISTS (
              select  
                  ref_18.student_id3 as c0, 
                  ref_18.student_id as c1, 
                  ref_16.student_id4 as c2, 
                  ref_17.student_id4 as c3
                from 
                  students3 as ref_19
                where (ref_14.ttt !=
-- 1804289383
 ref_16.ttt) 
                  and ((EXISTS (
                      select  
                          ref_13.student_id as c0, 
                          ref_14.ttt as c1, 
                          ref_17.student_id4 as c2, 
                          ref_13.student_id as c3, 
                          ref_18.student_id2 as c4, 
                          ref_11.ttt as c5, 
                          ref_18.student_id as c6
                        from 
                          students as ref_20
                        where (1<>1))) 
                    and (ref_17.xxxxxxxx MOD
-- 2009726312
 ref_18.student_id3))))
        right join students3 as ref_21
        on (ref_14.student_id4 &
-- 2053999932
 null)
      right join (select  
            ref_22.xxxxxxxx as c0, 
            ref_22.student_id4 as c1, 
            ref_23.student_id3 as c2, 
            ref_24.xxxxxxxx as c3, 
            ref_25.ttt as c4, 
            ref_22.ttt as c5, 
            ref_22.ttt as c6, 
            ref_24.ttt as c7, 
            ref_22.xxxxxxxx as c8, 
            ref_25.xxxxxxxx as c9, 
            ref_24.student_id4 as c10, 
            ref_24.xxxxxxxx as c11, 
            (select student_id from students)
               as c12, 
            ref_25.xxxxxxxx as c13
          from 
            students3 as ref_22
                  left join students as ref_23
                  on (ref_23.student_id =
-- 1797073940
 ref_23.student_id2)
                right join students3 as ref_24
                on (ref_22.ttt LIKE
-- 1974806403
 ref_22.ttt)
              right join students3 as ref_25
              on (EXISTS (
                  select  
                      ref_25.student_id4 as c0, 
                      ref_22.ttt as c1, 
                      ref_24.xxxxxxxx as c2, 
                      ref_22.ttt as c3, 
                      ref_22.student_id4 as c4, 
                      ref_23.student_id as c5, 
                      ref_23.student_id3 as c6, 
                      ref_24.xxxxxxxx as c7, 
                      ref_22.ttt as c8
                    from 
                      students3 as ref_26
                    where ref_26.ttt =
-- 1070575321
 ref_26.xxxxxxxx))
          where (1<>1)) as subq_1
      on ((null XOR
-- 478034945
 ref_10.xxxxxxxx) 
          or ((subq_1.c0 &
-- 1749698586
 ref_11.student_id4) 
            and (subq_1.c11 <>
-- 1065103348
 subq_1.c9)))
    on ((ref_5.xxxxxxxx is NULL) 
        and (ref_21.student_id4 ||
-- 1388803074
 ref_3.xxxxxxxx))
where coalesce(subq_1.c5,
    ref_17.ttt) >
-- 446340713
 VALUES
-- 1675439379
(
    subq_1.c4)