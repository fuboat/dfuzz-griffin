select distinct 
  ref_13.xxxxxxxx as c0, 
  ref_12.student_id2 as c1, 
  ref_2.xxxxxxxx as c2
from 
  students as ref_0
      inner join (select  
            ref_1.ttt as c0, 
            ref_1.ttt as c1, 
            ref_1.ttt as c2, 
            ref_1.xxxxxxxx as c3, 
            ref_1.student_id4 as c4, 
            ref_1.xxxxxxxx as c5, 
            37 as c6, 
            ref_1.ttt as c7, 
            (select student_id4 from students3)
               as c8, 
            12 as c9, 
            ref_1.xxxxxxxx as c10, 
            ref_1.ttt as c11, 
            ref_1.student_id4 as c12, 
            (select xxxxxxxx from students3)
               as c13, 
            ref_1.ttt as c14, 
            ref_1.ttt as c15
          from 
            students3 as ref_1
          where ref_1.student_id4 is not NULL) as subq_0
      on (subq_0.c9 ||
-- 1319041805
 subq_0.c14)
    right join students3 as ref_2
          right join students3 as ref_3
                right join students as ref_4
                on ((ref_4.student_id3 is NULL) 
                    or (((1=1)) 
                      or (ref_3.ttt &&
-- 1376710097
 ref_3.student_id4)))
              inner join students3 as ref_5
              on ((1<>1))
            right join students as ref_6
            on ((select xxxxxxxx from students3)
                   LIKE
-- 860516127
 ref_3.ttt)
          on (ref_3.xxxxxxxx AND
-- 1315209188
 (select ttt from students3)
                )
        inner join students as ref_7
                inner join students3 as ref_8
                on (ref_8.ttt >
-- 780821396
 ref_8.ttt)
              inner join students3 as ref_9
              on (ref_8.ttt *
-- 1120048829
 ref_9.xxxxxxxx)
            right join students as ref_10
            on ((1<>1))
          inner join students as ref_11
              inner join students as ref_12
              on ((select ttt from students3)
                     <>
-- 1776808933
 (select xxxxxxxx from students3)
                    )
            inner join students3 as ref_13
              inner join students3 as ref_14
              on (ref_14.ttt XOR
-- 1051858969
 ref_13.ttt)
            on ((ref_14.ttt /
-- 1869470124
 ref_13.ttt) 
                and ((select xxxxxxxx from students3)
                     AND
-- 677870460
 ref_13.xxxxxxxx))
          on (ref_13.ttt >=
-- 1017679567
 ref_14.xxxxxxxx)
        on ((1<>1))
      right join (select  
            ref_19.xxxxxxxx as c0, 
            ref_15.ttt as c1, 
            ref_18.student_id as c2
          from 
            students3 as ref_15
                inner join students3 as ref_16
                  left join students3 as ref_17
                  on (ref_16.student_id4 XOR
-- 959372260
 ref_17.student_id4)
                on (ref_16.xxxxxxxx =
-- 1797073940
 ref_16.ttt)
              right join students as ref_18
                inner join students3 as ref_19
                on (ref_18.student_id3 = ref_19.student_id4 )
              on (((ref_18.student_id3 /
-- 1244316437
 ref_15.ttt) 
                    or (ref_16.student_id4 XOR
-- 959372260
 ref_18.student_id)) 
                  and (ref_19.ttt ^
-- 1152645729
 ref_15.ttt))
          where ref_15.ttt &&
-- 1687926652
 ref_15.xxxxxxxx) as subq_1
      on (ref_6.student_id2 = subq_1.c2 )
    on (ref_0.student_id = ref_11.student_id )
where (((1<>1)) 
    and ((ref_3.xxxxxxxx MOD
-- 1184214677
 ref_14.xxxxxxxx) 
      and (ref_6.student_id %
-- 1914544919
 ref_5.ttt))) 
  or ((ref_9.xxxxxxxx AND
-- 677870460
 VALUES
-- 1923933022
(
        subq_0.c2)) 
    or ((1=1)))