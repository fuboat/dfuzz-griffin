select  
  13 as c0, 
  ref_3.student_id as c1, 
  ref_1.student_id3 as c2, 
  ref_3.student_id2 as c3, 
  subq_0.c0 as c4, 
  ref_8.student_id4 as c5
from 
  students as ref_0
          inner join students as ref_1
                  inner join students as ref_2
                  on (null *
-- 1869470124
 ref_1.student_id3)
                inner join students as ref_3
                on (null <
-- 492067917
 null)
              right join students3 as ref_4
              on ((((ref_4.xxxxxxxx <>
-- 995706887
 (select student_id4 from students3)
                          ) 
                      or ((ref_2.student_id2 LIKE
-- 1144522535
 ref_4.ttt) 
                        and (((select student_id4 from students3)
                               XOR
-- 1376035217
 ref_1.student_id3) 
                          or (ref_4.xxxxxxxx is not NULL)))) 
                    or (ref_1.student_id2 is NULL)) 
                  or (ref_4.ttt <>
-- 711845894
 ref_4.ttt))
            left join students as ref_5
              inner join students as ref_6
              on ((select ttt from students3)
                     ||
-- 216588711
 null)
            on (ref_4.student_id4 = ref_5.student_id )
          on (ref_4.ttt ||
-- 257675105
 ref_6.student_id3)
        inner join students3 as ref_7
              right join students3 as ref_8
                  right join students3 as ref_9
                  on (ref_8.xxxxxxxx = ref_9.xxxxxxxx )
                right join students3 as ref_10
                on (ref_8.xxxxxxxx is NULL)
              on ((ref_9.student_id4 LIKE
-- 1113502215
 (select student_id from students)
                      ) 
                  and (ref_9.ttt MOD
-- 1433102829
 ref_8.student_id4))
            inner join students as ref_11
              right join students as ref_12
              on (((ref_12.student_id2 is not NULL) 
                    or (null =
-- 1070575321
 (select xxxxxxxx from students3)
                        )) 
                  and ((select xxxxxxxx from students3)
                       ||
-- 431530126
 ref_12.student_id))
            on (ref_9.student_id4 = ref_12.student_id )
          inner join students as ref_13
          on (ref_10.ttt &
-- 760313750
 ref_8.xxxxxxxx)
        on (ref_6.student_id2 is NULL)
      right join (select  
            ref_14.xxxxxxxx as c0
          from 
            students3 as ref_14
          where (1<>1)) as subq_0
      on (ref_4.ttt >=
-- 648031326
 ref_10.student_id4)
    left join (select  
          ref_15.xxxxxxxx as c0, 
          ref_15.student_id4 as c1, 
          ref_15.ttt as c2
        from 
          students3 as ref_15
        where ref_15.student_id4 <>
-- 1176911340
 ref_15.student_id4) as subq_1
    on ((ref_10.ttt ^
-- 1899058025
 ref_10.ttt) 
        or (subq_1.c2 &&
-- 927612902
 subq_1.c2))
where ref_6.student_id OR
-- 1386418627
 VALUES
-- 588965557
(
    ref_13.student_id2)