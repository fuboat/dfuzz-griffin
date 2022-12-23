select  
  ref_4.student_id4 as c0, 
  subq_0.c2 as c1, 
  case when ref_20.xxxxxxxx is NULL then ref_8.xxxxxxxx else ref_8.xxxxxxxx end
     as c2, 
  ref_15.student_id2 as c3
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.student_id4 as c1, 
            ref_0.ttt as c2, 
            ref_0.xxxxxxxx as c3, 
            ref_0.student_id4 as c4, 
            ref_0.ttt as c5
          from 
            students3 as ref_0
          where ref_0.student_id4 is NULL) as subq_0
      inner join (select  
            ref_2.xxxxxxxx as c0, 
            ref_2.ttt as c1, 
            ref_3.student_id2 as c2
          from 
            students as ref_1
              left join students3 as ref_2
                inner join students as ref_3
                on (ref_2.student_id4 |
-- 386080107
 ref_2.xxxxxxxx)
              on (ref_1.student_id3 = ref_2.student_id4 )
          where ref_2.xxxxxxxx <>
-- 5767280
 ref_3.student_id2) as subq_1
      on (subq_1.c0 >=
-- 400721643
 case when subq_0.c0 is NULL then subq_1.c0 else subq_1.c0 end
            )
    left join students3 as ref_4
        inner join students3 as ref_5
              right join students3 as ref_6
                  inner join students3 as ref_7
                  on ((select xxxxxxxx from students3)
                         ||
-- 259084418
 ref_6.xxxxxxxx)
                left join students3 as ref_8
                on (ref_7.student_id4 = ref_8.student_id4 )
              on ((select ttt from students3)
                     XOR
-- 1093637714
 ref_5.xxxxxxxx)
            inner join students3 as ref_9
              inner join students as ref_10
                inner join students3 as ref_11
                on (ref_10.student_id2 = ref_11.student_id4 )
              on ((1=1))
            on ((((select student_id from students)
                       is not NULL) 
                  and (ref_11.ttt >
-- 1751613104
 ref_7.xxxxxxxx)) 
                and (ref_9.student_id4 MOD
-- 634539887
 ref_6.xxxxxxxx))
          right join students3 as ref_12
            left join students3 as ref_13
              left join students as ref_14
              on (((1=1)) 
                  or (ref_14.student_id3 is not NULL))
            on (ref_12.student_id4 is not NULL)
          on (ref_11.student_id4 is not NULL)
        on (ref_5.student_id4 |
-- 386080107
 ref_4.xxxxxxxx)
      left join students as ref_15
          inner join students as ref_16
          on ((1<>1))
        inner join students as ref_17
            left join students as ref_18
            on ((select ttt from students3)
                   <
-- 2053749517
 ref_17.student_id2)
          inner join students3 as ref_19
            inner join students3 as ref_20
            on ((1<>1))
          on ((((1<>1)) 
                and ((1=1))) 
              or (ref_19.ttt >
-- 1959405922
 ref_18.student_id))
        on (ref_15.student_id2 = ref_17.student_id )
      on (ref_19.student_id4 |
-- 432029716
 ref_12.ttt)
    on (((ref_8.xxxxxxxx |
-- 1720746506
 ref_9.xxxxxxxx) 
          and (ref_20.xxxxxxxx =
-- 1000035909
 ref_13.xxxxxxxx)) 
        and (VALUES
-- 1472119602
(
            ref_7.ttt) <
-- 2053749517
 ref_7.student_id4))
where ref_4.student_id4 <
-- 553718508
 case when ref_16.student_id ||
-- 108133688
 ref_9.ttt then ref_4.xxxxxxxx else ref_4.xxxxxxxx end
    