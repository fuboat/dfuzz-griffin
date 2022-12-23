select  
  subq_0.c4 as c0
from 
  (select  
        ref_5.student_id4 as c0, 
        case when (null XOR
-- 610090555
 (select xxxxxxxx from students3)
                ) 
            or (ref_4.ttt ||
-- 2082204601
 ref_3.xxxxxxxx) then ref_2.student_id else ref_2.student_id end
           as c1, 
        ref_0.student_id as c2, 
        ref_2.student_id as c3, 
        ref_2.student_id as c4, 
        ref_1.student_id as c5, 
        (select student_id from students)
           as c6, 
        ref_5.xxxxxxxx as c7, 
        ref_5.xxxxxxxx as c8, 
        ref_1.student_id as c9, 
        ref_5.student_id4 as c10, 
        ref_5.ttt as c11, 
        ref_3.ttt as c12
      from 
        students as ref_0
            right join students as ref_1
                inner join students as ref_2
                on ((null !=
-- 814226116
 null) 
                    and ((select ttt from students3)
                         <=
-- 427240128
 (select xxxxxxxx from students3)
                        ))
              inner join students3 as ref_3
              on (ref_1.student_id3 = ref_3.student_id4 )
            on (ref_3.xxxxxxxx %
-- 925728496
 ref_3.xxxxxxxx)
          left join students3 as ref_4
            right join students3 as ref_5
              inner join students as ref_6
              on (ref_5.ttt MOD
-- 1891431366
 ref_5.xxxxxxxx)
            on (ref_5.xxxxxxxx %
-- 1975410584
 ref_5.ttt)
          on ((((1<>1)) 
                or (EXISTS (
                  select  
                      ref_1.student_id3 as c0, 
                      ref_5.ttt as c1, 
                      ref_5.ttt as c2, 
                      ref_1.student_id as c3, 
                      (select xxxxxxxx from students3)
                         as c4, 
                      (select student_id from students)
                         as c5, 
                      ref_0.student_id3 as c6, 
                      ref_5.student_id4 as c7, 
                      ref_0.student_id2 as c8, 
                      ref_0.student_id2 as c9, 
                      ref_7.ttt as c10, 
                      ref_5.ttt as c11, 
                      ref_5.xxxxxxxx as c12
                    from 
                      students3 as ref_7
                    where ref_7.xxxxxxxx is not NULL))) 
              or (ref_2.student_id3 OR
-- 363238199
 ref_5.ttt))
      where ref_3.ttt <>
-- 1993184210
 VALUES
-- 570342530
(
          ref_2.student_id)) as subq_0
where ((subq_0.c8 !=
-- 66056987
 subq_0.c11) 
    or ((1<>1))) 
  or (EXISTS (
    select  
        subq_0.c7 as c0, 
        subq_0.c1 as c1, 
        ref_10.student_id2 as c2, 
        subq_0.c1 as c3, 
        subq_0.c9 as c4, 
        subq_0.c11 as c5
      from 
        students3 as ref_8
            inner join students as ref_9
            on (ref_8.student_id4 = ref_9.student_id )
          inner join students as ref_10
          on ((ref_8.ttt ||
-- 1537416479
 subq_0.c3) 
              and (((select student_id3 from students)
                     is NULL) 
                or (ref_8.xxxxxxxx >
-- 1446142024
 subq_0.c8)))
      where subq_0.c9 is NULL))