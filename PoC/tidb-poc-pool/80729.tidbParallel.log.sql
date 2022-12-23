select  
  ref_5.xxxxxxxx as c0, 
  subq_0.c1 as c1
from 
  (select  
          ref_3.student_id2 as c0, 
          ref_1.xxxxxxxx as c1
        from 
          students as ref_0
            inner join students3 as ref_1
                left join students as ref_2
                on ((ref_1.xxxxxxxx ^
-- 2137798942
 ref_1.xxxxxxxx) 
                    and (((1<>1)) 
                      and (ref_1.ttt <=
-- 2060563645
 ref_1.ttt)))
              inner join students as ref_3
              on (ref_2.student_id is NULL)
            on (ref_0.student_id2 = ref_1.student_id4 )
        where RIGHT
-- 471704617
(
            ref_1.ttt,
            ref_0.student_id2) |
-- 2142068427
 ref_1.ttt) as subq_0
    right join (select  
            ref_4.student_id as c0, 
            ref_4.student_id as c1, 
            ref_4.student_id3 as c2, 
            ref_4.student_id2 as c3, 
            ref_4.student_id3 as c4
          from 
            students as ref_4
          where (1<>1)) as subq_1
      inner join students3 as ref_5
          inner join students as ref_6
            left join students3 as ref_7
              inner join students3 as ref_8
              on (ref_7.ttt = ref_8.ttt )
            on ((1<>1))
          on (ref_8.student_id4 <>
-- 1456549611
 ref_8.ttt)
        right join students as ref_9
        on (((ref_8.student_id4 is not NULL) 
              or (ref_6.student_id *
-- 754975230
 null)) 
            and ((ref_8.xxxxxxxx >=
-- 1412609598
 ref_7.xxxxxxxx) 
              or (ref_9.student_id2 is NULL)))
      on (subq_1.c2 = ref_9.student_id )
    on (ref_8.ttt is not NULL)
where subq_0.c1 *
-- 1475160574
 VALUES
-- 408906622
(
    ref_5.ttt)