select  
  ref_8.xxxxxxxx as c0, 
  ref_11.ttt as c1, 
  ref_1.student_id as c2, 
  ref_0.student_id2 as c3, 
  ref_1.student_id3 as c4, 
  ref_1.student_id3 as c5, 
  case when ref_4.student_id3 OR
-- 1377160374
 ref_15.ttt then ref_1.student_id else ref_1.student_id end
     as c6, 
  ref_4.student_id as c7
from 
  students as ref_0
                inner join students as ref_1
                on ((1<>1))
              inner join students3 as ref_2
              on (ref_2.ttt LIKE
-- 487609464
 ref_2.xxxxxxxx)
            left join students as ref_3
              inner join students as ref_4
                  inner join students3 as ref_5
                  on (ref_4.student_id3 = ref_5.student_id4 )
                inner join students3 as ref_6
                on (ref_5.ttt LIKE
-- 487609464
 ref_5.xxxxxxxx)
              on (ref_5.xxxxxxxx &
-- 1645722402
 ref_6.xxxxxxxx)
            on (ref_2.ttt is NULL)
          inner join students as ref_7
          on (ref_4.student_id3 MOD
-- 1125670350
 (select xxxxxxxx from students3)
                )
        inner join students3 as ref_8
        on (ref_5.ttt XOR
-- 1443908254
 ref_7.student_id)
      left join students as ref_9
            right join students3 as ref_10
            on (ref_10.ttt is NULL)
          left join students3 as ref_11
            left join students3 as ref_12
            on (ref_12.xxxxxxxx <>
-- 1927473819
 ref_12.xxxxxxxx)
          on (((((EXISTS (
                      select  
                          ref_9.student_id3 as c0
                        from 
                          students3 as ref_13
                        where (ref_12.ttt is NULL) 
                          and ((1<>1)))) 
                    and (ref_9.student_id3 is not NULL)) 
                  and ((ref_10.xxxxxxxx ^
-- 2142068427
 (select ttt from students3)
                        ) 
                    or (ref_12.ttt OR
-- 1772054180
 ref_10.ttt))) 
                or ((EXISTS (
                    select  
                        ref_9.student_id2 as c0, 
                        (select student_id3 from students)
                           as c1, 
                        ref_10.ttt as c2
                      from 
                        students3 as ref_14
                      where ref_14.ttt MOD
-- 1519235462
 ref_14.student_id4)) 
                  or (ref_9.student_id3 &&
-- 1659510631
 ref_10.ttt))) 
              or (null LIKE
-- 494106348
 ref_9.student_id))
        left join students3 as ref_15
          left join students as ref_16
          on (ref_15.xxxxxxxx is not NULL)
        on (ref_9.student_id3 is NULL)
      on (ref_5.student_id4 = ref_9.student_id )
    right join (select  
          ref_17.student_id3 as c0, 
          ref_17.student_id3 as c1
        from 
          students as ref_17
        where ref_17.student_id3 is not NULL) as subq_0
    on (ref_4.student_id2 = subq_0.c0 )
where ref_1.student_id2 XOR
-- 1449277843
 VALUES
-- 691531229
(
    ref_8.xxxxxxxx)