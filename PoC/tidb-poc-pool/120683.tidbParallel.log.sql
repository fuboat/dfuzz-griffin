select  
  subq_0.c10 as c0, 
  16 as c1
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_3.xxxxxxxx as c1, 
        ref_0.student_id4 as c2, 
        (select student_id from students)
           as c3, 
        ref_0.student_id4 as c4, 
        ref_2.student_id2 as c5, 
        ref_2.student_id2 as c6, 
        ref_1.student_id2 as c7, 
        ref_3.ttt as c8, 
        ref_0.ttt as c9, 
        ref_1.student_id as c10, 
        ref_1.student_id3 as c11, 
        ref_2.student_id2 as c12
      from 
        students3 as ref_0
          inner join students as ref_1
            inner join students as ref_2
              right join students3 as ref_3
              on (ref_3.ttt is NULL)
            on (EXISTS (
                select  
                    ref_3.ttt as c0, 
                    ref_4.student_id3 as c1, 
                    ref_1.student_id as c2, 
                    16 as c3, 
                    ref_2.student_id as c4, 
                    ref_3.student_id4 as c5, 
                    ref_1.student_id3 as c6, 
                    ref_2.student_id3 as c7, 
                    ref_2.student_id3 as c8, 
                    ref_3.student_id4 as c9, 
                    ref_2.student_id2 as c10, 
                    17 as c11
                  from 
                    students as ref_4
                  where ref_4.student_id is not NULL))
          on ((((1=1)) 
                and ((((EXISTS (
                        select  
                            ref_3.student_id4 as c0, 
                            ref_5.student_id as c1, 
                            ref_1.student_id as c2, 
                            (select student_id3 from students)
                               as c3, 
                            ref_2.student_id as c4, 
                            ref_1.student_id3 as c5, 
                            ref_5.student_id3 as c6, 
                            ref_2.student_id2 as c7, 
                            ref_5.student_id3 as c8, 
                            ref_5.student_id3 as c9
                          from 
                            students as ref_5
                          where EXISTS (
                            select  
                                ref_1.student_id3 as c0, 
                                ref_2.student_id3 as c1, 
                                ref_3.student_id4 as c2, 
                                (select student_id4 from students3)
                                   as c3, 
                                12 as c4, 
                                ref_2.student_id3 as c5, 
                                ref_2.student_id as c6, 
                                ref_1.student_id2 as c7
                              from 
                                students3 as ref_6
                              where ((1=1)) 
                                or ((1=1))))) 
                      or (ref_0.xxxxxxxx |
-- 937558955
 ref_0.student_id4)) 
                    or (((ref_3.ttt OR
-- 1156541312
 ref_1.student_id) 
                        and (ref_3.xxxxxxxx is NULL)) 
                      and (ref_3.ttt <
-- 1359512183
 ref_2.student_id2))) 
                  and (EXISTS (
                    select  
                        ref_1.student_id2 as c0, 
                        ref_2.student_id2 as c1, 
                        11 as c2, 
                        ref_1.student_id3 as c3, 
                        ref_3.student_id4 as c4
                      from 
                        students as ref_7
                      where (1<>1))))) 
              or (ref_0.ttt MOD
-- 1866000081
 ref_2.student_id))
      where ref_2.student_id3 =
-- 1389867269
 VALUES
-- 962564682
(
          ref_0.ttt)) as subq_0
where subq_0.c1 <
-- 654887343
 coalesce(subq_0.c2,
    (select student_id from students)
      )