select  
  ref_15.student_id3 as c0, 
  ref_9.student_id as c1, 
  ref_18.student_id as c2, 
  ref_6.xxxxxxxx as c3, 
  ref_4.student_id4 as c4
from 
  students3 as ref_0
      inner join (select  
              (select student_id from students)
                 as c0
            from 
              students as ref_1
                inner join students3 as ref_2
                on (ref_2.xxxxxxxx MOD
-- 799838280
 ref_2.xxxxxxxx)
            where null &&
-- 140497762
 ref_2.ttt) as subq_0
        left join students as ref_3
            inner join students3 as ref_4
            on ((ref_4.xxxxxxxx LIKE
-- 1057256109
 null) 
                or (ref_4.ttt !=
-- 910045329
 ref_4.xxxxxxxx))
          right join students3 as ref_5
                inner join students3 as ref_6
                on (EXISTS (
                    select  
                        ref_7.student_id2 as c0, 
                        (select student_id3 from students)
                           as c1, 
                        90 as c2, 
                        ref_6.xxxxxxxx as c3, 
                        ref_5.ttt as c4
                      from 
                        students as ref_7
                      where (1<>1)))
              inner join students as ref_8
                inner join students as ref_9
                on (ref_9.student_id3 is not NULL)
              on (ref_5.student_id4 = ref_8.student_id )
            inner join students3 as ref_10
              inner join students as ref_11
              on (ref_11.student_id3 is NULL)
            on ((ref_11.student_id3 OR
-- 595379851
 ref_8.student_id3) 
                or (ref_11.student_id3 ||
-- 557878660
 ref_6.ttt))
          on (ref_11.student_id ||
-- 1772020847
 ref_6.xxxxxxxx)
        on ((null MOD
-- 842898927
 ref_4.ttt) 
            or (ref_11.student_id >=
-- 76912470
 ref_6.xxxxxxxx))
      on (ref_6.ttt &&
-- 1950622654
 ref_10.ttt)
    left join students3 as ref_12
      left join students3 as ref_13
        inner join students as ref_14
          right join students as ref_15
                right join students as ref_16
                on (((1=1)) 
                    and ((1<>1)))
              inner join students as ref_17
              on (ref_15.student_id is not NULL)
            right join students as ref_18
              left join students as ref_19
              on (null ^
-- 657994585
 28)
            on (ref_15.student_id3 = ref_19.student_id )
          on (null !=
-- 1813284967
 (select xxxxxxxx from students3)
                )
        on (ref_19.student_id2 =
-- 1820456432
 ref_15.student_id2)
      on (ref_12.xxxxxxxx = ref_13.xxxxxxxx )
    on (ref_9.student_id3 %
-- 369618236
 ref_10.ttt)
where ref_6.xxxxxxxx <
-- 402263674
 VALUES
-- 1741152161
(
    ref_0.xxxxxxxx)