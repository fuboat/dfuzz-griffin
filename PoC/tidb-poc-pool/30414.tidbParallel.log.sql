select  
  subq_1.c4 as c0, 
  subq_1.c4 as c1, 
  subq_0.c2 as c2, 
  subq_0.c7 as c3
from 
  (select  
          (select ttt from students3)
             as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id3 as c4, 
          (select student_id2 from students)
             as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id3 as c7, 
          ref_0.student_id as c8, 
          92 as c9
        from 
          students as ref_0
        where EXISTS (
          select  
              ref_2.ttt as c0, 
              ref_2.ttt as c1, 
              ref_0.student_id as c2, 
              ref_0.student_id3 as c3, 
              ref_0.student_id3 as c4, 
              ref_1.student_id3 as c5, 
              ref_2.ttt as c6, 
              ref_1.student_id2 as c7
            from 
              students as ref_1
                inner join students3 as ref_2
                on (((ref_2.xxxxxxxx <
-- 1034949299
 ref_2.xxxxxxxx) 
                      and (ref_2.xxxxxxxx is not NULL)) 
                    or (ref_0.student_id2 *
-- 150122846
 (select student_id from students)
                        ))
            where (ref_2.ttt ^
-- 1645933681
 ref_2.ttt) 
              or ((((select xxxxxxxx from students3)
                       XOR
-- 1647149314
 ref_2.ttt) 
                  or (ref_1.student_id2 >=
-- 1137949908
 ref_0.student_id2)) 
                or ((1<>1))))) as subq_0
    right join (select  
          ref_3.xxxxxxxx as c0, 
          ref_3.student_id4 as c1, 
          ref_3.student_id4 as c2, 
          ref_3.student_id4 as c3, 
          ref_3.ttt as c4
        from 
          students3 as ref_3
        where (select xxxxxxxx from students3)
             OR
-- 309198987
 ref_3.xxxxxxxx) as subq_1
    on ((select ttt from students3)
           !=
-- 1957747793
 subq_0.c1)
where (case when (subq_0.c0 <=
-- 1335354340
 subq_0.c0) 
        and ((1<>1)) then SIGN
-- 1728970290
(
        subq_1.c0) else SIGN
-- 1728970290
(
        subq_1.c0) end
       %
-- 184803526
 VALUES
-- 280707300
(
      subq_0.c4)) 
  or (nullif(subq_1.c3,
      subq_0.c5) *
-- 1231192379
 (select xxxxxxxx from students3)
      )