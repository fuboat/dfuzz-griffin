select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2, 
  subq_0.c3 as c3, 
  subq_0.c3 as c4, 
  subq_0.c0 as c5, 
  subq_0.c2 as c6, 
  subq_0.c2 as c7, 
  subq_0.c3 as c8, 
  subq_0.c1 as c9
from 
  (select  
        ref_1.student_id2 as c0, 
        ref_2.student_id3 as c1, 
        ref_0.student_id3 as c2, 
        ref_2.student_id2 as c3
      from 
        students as ref_0
            right join students as ref_1
            on (ref_0.student_id3 = ref_1.student_id )
          right join students as ref_2
            left join students3 as ref_3
            on (((ref_3.ttt /
-- 1320277392
 ref_3.student_id4) 
                  or (ref_2.student_id &&
-- 1261982913
 ref_3.xxxxxxxx)) 
                and ((ref_3.xxxxxxxx |
-- 273063951
 (select xxxxxxxx from students3)
                      ) 
                  or (((1=1)) 
                    or (((ref_3.ttt &
-- 930369539
 ref_3.ttt) 
                        or (ref_3.student_id4 is NULL)) 
                      and (((ref_2.student_id is NULL) 
                          and ((ref_2.student_id3 /
-- 2001252297
 null) 
                            or ((1<>1)))) 
                        or ((EXISTS (
                            select  
                                ref_3.xxxxxxxx as c0, 
                                60 as c1
                              from 
                                students3 as ref_4
                              where (1=1))) 
                          or (ref_2.student_id2 is not NULL)))))))
          on (ref_1.student_id2 %
-- 926987596
 ref_2.student_id2)
      where 81 is not NULL) as subq_0
where (null ||
-- 1045280395
 null) 
  or (nullif(subq_0.c1,
      subq_0.c0) /
-- 1311824334
 VALUES
-- 1499328347
(
      subq_0.c1))