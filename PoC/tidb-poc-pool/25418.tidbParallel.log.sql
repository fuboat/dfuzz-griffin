select  
  subq_0.c4 as c0
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_2.ttt as c1, 
        ref_0.student_id as c2, 
        ref_8.xxxxxxxx as c3, 
        ref_7.student_id3 as c4
      from 
        students as ref_0
            right join students as ref_1
              inner join students3 as ref_2
                inner join students3 as ref_3
                  inner join students as ref_4
                  on (ref_3.ttt !=
-- 1648230642
 ref_3.ttt)
                on (ref_2.xxxxxxxx /
-- 166784600
 ref_2.xxxxxxxx)
              on ((((ref_1.student_id OR
-- 2134627803
 53) 
                      or (((1=1)) 
                        and ((1<>1)))) 
                    and (ref_4.student_id %
-- 258493785
 ref_4.student_id)) 
                  and (((((ref_3.student_id4 &
-- 720770326
 ref_2.xxxxxxxx) 
                          and (((ref_2.ttt /
-- 1653567869
 ref_2.ttt) 
                              and ((1<>1))) 
                            or (87 >=
-- 1555917759
 ref_1.student_id2))) 
                        or (ref_3.ttt LIKE
-- 1626136052
 ref_1.student_id2)) 
                      or (((ref_1.student_id2 is not NULL) 
                          and ((ref_4.student_id3 !=
-- 195958573
 ref_4.student_id) 
                            and ((ref_2.xxxxxxxx >=
-- 1070196444
 ref_1.student_id2) 
                              or ((1<>1))))) 
                        and ((1=1)))) 
                    and (EXISTS (
                      select  
                          ref_4.student_id2 as c0, 
                          ref_1.student_id2 as c1, 
                          ref_2.student_id4 as c2, 
                          ref_5.student_id4 as c3, 
                          ref_4.student_id as c4, 
                          ref_1.student_id2 as c5, 
                          ref_2.ttt as c6
                        from 
                          students3 as ref_5
                        where ref_5.student_id4 is NULL))))
            on (ref_0.student_id2 = ref_3.student_id4 )
          inner join students3 as ref_6
            left join students as ref_7
              inner join students3 as ref_8
              on (ref_7.student_id2 &&
-- 535855657
 ref_8.xxxxxxxx)
            on ((select student_id4 from students3)
                   <>
-- 346212866
 ref_8.xxxxxxxx)
          on ((select student_id2 from students)
                 is not NULL)
      where ref_7.student_id2 is NULL) as subq_0
where ((subq_0.c0 ^
-- 1915991275
 subq_0.c0) 
    or (VALUES
-- 1061661180
(
        subq_0.c2) &&
-- 535855657
 subq_0.c3)) 
  and ((subq_0.c3 MOD
-- 314760620
 left
-- 1157247224
(
        subq_0.c4,
        subq_0.c3)) 
    and (subq_0.c1 &&
-- 1744893147
 subq_0.c4))