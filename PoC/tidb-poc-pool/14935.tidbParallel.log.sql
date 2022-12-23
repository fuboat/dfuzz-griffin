select  
  ltrim
-- 1870464947
(
    ref_10.student_id2) as c0, 
  ref_0.student_id as c1, 
  case when (1=1) then case when ref_9.ttt XOR
-- 873524566
 ref_2.ttt then ref_9.xxxxxxxx else ref_9.xxxxxxxx end
       else case when ref_9.ttt XOR
-- 873524566
 ref_2.ttt then ref_9.xxxxxxxx else ref_9.xxxxxxxx end
       end
     as c2, 
  ref_7.xxxxxxxx as c3, 
  ref_12.student_id2 as c4
from 
  students as ref_0
    inner join students3 as ref_1
          inner join students3 as ref_2
          on (ref_2.student_id4 is NULL)
        inner join students3 as ref_3
            right join students3 as ref_4
            on ((ref_3.student_id4 OR
-- 1156541312
 ref_3.student_id4) 
                or ((ref_3.ttt is not NULL) 
                  and ((1=1))))
          inner join students as ref_5
            right join students3 as ref_6
              right join students3 as ref_7
                  inner join students as ref_8
                  on (ref_7.student_id4 = ref_8.student_id )
                left join students3 as ref_9
                  inner join students as ref_10
                  on (((ref_9.ttt &&
-- 1330573317
 ref_9.ttt) 
                        or ((1=1))) 
                      and ((1=1)))
                on (ref_8.student_id = ref_10.student_id )
              on (ref_9.student_id4 AND
-- 1545032460
 ref_7.xxxxxxxx)
            on (ref_7.student_id4 OR
-- 885799631
 ref_6.ttt)
          on (ref_3.student_id4 = ref_10.student_id )
        on (ref_6.student_id4 is NULL)
      right join students3 as ref_11
        inner join students as ref_12
          left join students as ref_13
          on (ref_12.student_id3 is not NULL)
        on (ref_13.student_id3 is not NULL)
      on ((1=1))
    on (VALUES
-- 1028676782
(
          ref_2.student_id4) %
-- 412776091
 ref_0.student_id)
where json_object
-- 264299455
(
    (select xxxxxxxx from students3)
      ,
    ref_6.xxxxxxxx) is not NULL