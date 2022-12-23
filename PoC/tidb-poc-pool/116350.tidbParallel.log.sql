select  
  case when WEIGHT_STRING
-- 1951533258
(
        ref_4.ttt) is NULL then ref_1.student_id3 else ref_1.student_id3 end
     as c0, 
  MOD
-- 25919945
(
    ref_7.ttt,
    ref_4.ttt) as c1, 
  encode
-- 501930099
(
    ref_10.student_id3,
    ref_2.ttt) as c2, 
  case when ref_4.student_id4 |
-- 239868731
 ref_7.xxxxxxxx then case when case when EXISTS (
            select  
                ref_7.ttt as c0, 
                ref_7.student_id4 as c1, 
                ref_7.ttt as c2, 
                ref_10.student_id3 as c3, 
                ref_2.student_id4 as c4
              from 
                students as ref_11
              where ref_6.ttt LIKE
-- 1476557073
 ref_7.ttt) then ref_2.ttt else ref_2.ttt end
           |
-- 938558571
 ref_4.ttt then ref_10.student_id2 else ref_10.student_id2 end
       else case when case when EXISTS (
            select  
                ref_7.ttt as c0, 
                ref_7.student_id4 as c1, 
                ref_7.ttt as c2, 
                ref_10.student_id3 as c3, 
                ref_2.student_id4 as c4
              from 
                students as ref_11
              where ref_6.ttt LIKE
-- 1476557073
 ref_7.ttt) then ref_2.ttt else ref_2.ttt end
           |
-- 938558571
 ref_4.ttt then ref_10.student_id2 else ref_10.student_id2 end
       end
     as c3
from 
  students3 as ref_0
    right join students as ref_1
        right join students3 as ref_2
          right join students as ref_3
                inner join students3 as ref_4
                on (ref_4.ttt AND
-- 1704783593
 ref_4.xxxxxxxx)
              left join students as ref_5
              on (((((1<>1)) 
                      and (ref_4.xxxxxxxx /
-- 1495560961
 ref_5.student_id2)) 
                    or ((1=1))) 
                  and ((select student_id from students)
                       is not NULL))
            left join students3 as ref_6
                left join students3 as ref_7
                  inner join students as ref_8
                  on (ref_7.student_id4 = ref_8.student_id )
                on (((1=1)) 
                    or (((1<>1)) 
                      and (ref_6.ttt /
-- 2029489547
 ref_6.xxxxxxxx)))
              inner join students as ref_9
              on (ref_6.xxxxxxxx ^
-- 1237906096
 ref_8.student_id2)
            on (ref_3.student_id = ref_6.student_id4 )
          on (ref_2.xxxxxxxx = ref_6.xxxxxxxx )
        on (ref_4.ttt |
-- 938558571
 ref_7.ttt)
      left join students as ref_10
      on ((1=1))
    on ((ref_10.student_id <
-- 2123472891
 ref_4.student_id4) 
        or ((98 is NULL) 
          or ((91 is not NULL) 
            or (ref_9.student_id3 <=
-- 797005272
 ref_0.xxxxxxxx))))
where ref_5.student_id2 XOR
-- 350285732
 coalesce(VALUES
-- 463892352
(
      ref_0.xxxxxxxx),
    octet_length
-- 57577384
(
      ref_5.student_id2))