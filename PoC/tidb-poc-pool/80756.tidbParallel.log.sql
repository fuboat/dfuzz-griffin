select  
  ref_5.student_id2 as c0, 
  ref_13.student_id3 as c1, 
  ref_15.xxxxxxxx as c2, 
  ref_0.xxxxxxxx as c3, 
  ref_6.xxxxxxxx as c4, 
  (select student_id3 from students)
     as c5, 
  ref_12.student_id3 as c6, 
  TIME_FORMAT
-- 828984987
(
    ref_6.student_id4,
    ref_6.xxxxxxxx) as c7, 
  subq_1.c0 as c8, 
  ref_0.ttt as c9, 
  18 as c10, 
  ref_3.student_id3 as c11, 
  ref_5.student_id3 as c12, 
  ref_3.student_id2 as c13, 
  6 as c14, 
  ref_7.student_id3 as c15, 
  ref_4.student_id as c16, 
  (select xxxxxxxx from students3)
     as c17
from 
  students3 as ref_0
          inner join students as ref_1
            inner join students as ref_2
              inner join students as ref_3
              on (ref_2.student_id3 = ref_3.student_id )
            on ((1<>1))
          on (ref_0.student_id4 = ref_2.student_id )
        left join students as ref_4
            inner join students as ref_5
            on (ref_5.student_id2 &&
-- 1063958031
 ref_4.student_id2)
          inner join students3 as ref_6
            left join students as ref_7
            on (ref_6.student_id4 = ref_7.student_id )
          on (ref_4.student_id = ref_7.student_id )
        on (ref_2.student_id2 /
-- 1875335928
 ref_6.xxxxxxxx)
      inner join (select  
            ref_8.ttt as c0
          from 
            students3 as ref_8
                  inner join students as ref_9
                  on (ref_8.xxxxxxxx LIKE
-- 733053144
 ref_9.student_id2)
                inner join students as ref_10
                on ((1=1))
              right join students as ref_11
              on (ref_10.student_id2 &
-- 1780695788
 ref_8.ttt)
          where ref_9.student_id /
-- 1239036029
 ref_8.ttt) as subq_0
      on (ref_0.ttt = subq_0.c0 )
    right join students as ref_12
        inner join students as ref_13
        on ((select xxxxxxxx from students3)
               <
-- 392035568
 null)
      left join students as ref_14
        inner join students3 as ref_15
          inner join (select  
                ref_16.ttt as c0
              from 
                students3 as ref_16
              where (ref_16.ttt <=
-- 1494613810
 ref_16.ttt) 
                and ((1=1))) as subq_1
          on (ref_15.student_id4 *
-- 111537764
 ref_15.xxxxxxxx)
        on ((ref_15.xxxxxxxx *
-- 1275373743
 ref_15.xxxxxxxx) 
            and (subq_1.c0 MOD
-- 410409117
 ref_15.student_id4))
      on (((ref_15.xxxxxxxx ||
-- 1738110294
 ref_12.student_id) 
            and (ref_15.xxxxxxxx ^
-- 1655035325
 ref_15.ttt)) 
          or (ref_14.student_id is NULL))
    on (((ref_3.student_id3 *
-- 111537764
 (select xxxxxxxx from students3)
              ) 
          or (ref_4.student_id2 OR
-- 1051858969
 ref_14.student_id2)) 
        or (ref_3.student_id2 is NULL))
where coalesce(ref_7.student_id3,
    ref_7.student_id) *
-- 1117142618
 VALUES
-- 1594643385
(
    subq_0.c0)