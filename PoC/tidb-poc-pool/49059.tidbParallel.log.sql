select  
  subq_1.c0 as c0, 
  case when (subq_0.c8 !=
-- 336465782
 subq_0.c4) 
      or ((case when subq_0.c7 ^
-- 1280631491
 78 then subq_0.c2 else subq_0.c2 end
             is NULL) 
        or ((1=1))) then subq_1.c0 else subq_1.c0 end
     as c1
from 
  (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id3 as c1, 
          ref_2.student_id2 as c2, 
          ref_1.student_id2 as c3, 
          ref_0.ttt as c4, 
          ref_0.xxxxxxxx as c5, 
          ref_2.student_id as c6, 
          ref_1.student_id as c7, 
          ref_0.xxxxxxxx as c8, 
          64 as c9
        from 
          students3 as ref_0
            left join students as ref_1
              right join students as ref_2
              on (ref_1.student_id3 is NULL)
            on (ref_2.student_id3 /
-- 1875335928
 ref_0.xxxxxxxx)
        where (ref_1.student_id <
-- 933110197
 ref_0.xxxxxxxx) 
          or (ref_2.student_id2 AND
-- 932026304
 ref_0.student_id4)) as subq_0
    inner join (select  
          ACOS
-- 1988714904
(
            ref_4.ttt) as c0
        from 
          students as ref_3
            inner join students3 as ref_4
            on (70 is not NULL)
        where (ref_4.student_id4 ||
-- 431530126
 ref_4.ttt) 
          or ((1<>1))) as subq_1
    on (case when subq_0.c4 LIKE
-- 777720504
 null then subq_0.c4 else subq_0.c4 end
           OR
-- 885799631
 subq_0.c3)
where VALUES
-- 962564682
(
    subq_1.c0) /
-- 352118606
 subq_0.c3