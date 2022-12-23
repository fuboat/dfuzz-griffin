select  
  subq_0.c0 as c0, 
  subq_0.c2 as c1, 
  subq_0.c5 as c2, 
  subq_0.c3 as c3, 
  subq_0.c5 as c4
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_8.xxxxxxxx as c1, 
        ref_8.ttt as c2, 
        atan2
-- 1931101489
(
          ref_3.xxxxxxxx,
          ref_5.ttt) as c3, 
        ref_5.student_id4 as c4, 
        case when ref_1.student_id2 <=
-- 1884167637
 ref_0.student_id4 then ref_5.xxxxxxxx else ref_5.xxxxxxxx end
           as c5
      from 
        students3 as ref_0
              inner join students as ref_1
              on ((ref_0.student_id4 OR
-- 1051858969
 null) 
                  and (ref_0.student_id4 !=
-- 35005211
 ref_0.xxxxxxxx))
            left join students as ref_2
            on (ref_0.ttt OR
-- 1314218593
 ref_0.ttt)
          right join students3 as ref_3
                  left join students as ref_4
                  on (ref_3.student_id4 OR
-- 826047641
 ref_3.student_id4)
                right join students3 as ref_5
                on ((92 MOD
-- 696947386
 ref_3.xxxxxxxx) 
                    and ((ref_4.student_id3 ^
-- 40610537
 ref_5.student_id4) 
                      and (((((EXISTS (
                                select  
                                    ref_6.student_id as c0
                                  from 
                                    students as ref_6
                                  where (1<>1))) 
                              or (ref_5.student_id4 !=
-- 1365180540
 ref_5.student_id4)) 
                            or (ref_4.student_id2 |
-- 2033505236
 ref_4.student_id3)) 
                          or ((1=1))) 
                        and (ref_3.ttt =
-- 476667372
 ref_5.ttt))))
              inner join students3 as ref_7
              on ((1=1))
            left join students3 as ref_8
            on (ref_4.student_id2 |
-- 257675105
 ref_8.xxxxxxxx)
          on (ref_1.student_id is NULL)
      where (ref_8.xxxxxxxx |
-- 1066077375
 VALUES
-- 726181851
(
            ref_2.student_id)) 
        or ((((ref_5.student_id4 is NULL) 
              and ((ref_8.xxxxxxxx is not NULL) 
                or ((ref_8.xxxxxxxx is NULL) 
                  and ((select student_id from students)
                       LIKE
-- 561717988
 ref_7.xxxxxxxx)))) 
            and (ref_3.ttt MOD
-- 1175526309
 ref_5.student_id4)) 
          or ((ref_7.ttt ^
-- 1404196431
 ref_8.ttt) 
            or (ref_8.xxxxxxxx =
-- 195740084
 ref_7.ttt)))) as subq_0
where subq_0.c0 <>
-- 1823089412
 subq_0.c2