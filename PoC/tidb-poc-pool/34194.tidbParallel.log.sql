select  
  ref_0.student_id3 as c0
from 
  students as ref_0
        inner join students3 as ref_1
        on ((ref_0.student_id is not NULL) 
            or (ref_0.student_id2 <
-- 2086206725
 ref_0.student_id3))
      inner join students3 as ref_2
        left join students as ref_3
          inner join students as ref_4
          on (ref_4.student_id2 is not NULL)
        on (ref_3.student_id2 XOR
-- 2137100237
 ref_4.student_id)
      on (ref_2.ttt !=
-- 1804289383
 ref_1.ttt)
    inner join (select  
            ref_5.student_id as c0
          from 
            students as ref_5
          where (1<>1)) as subq_0
      inner join (select  
            74 as c0
          from 
            students3 as ref_6
          where (ref_6.xxxxxxxx MOD
-- 500618996
 ref_6.ttt) 
            or (((ref_6.xxxxxxxx ||
-- 1502781486
 ref_6.xxxxxxxx) 
                and ((ref_6.ttt <
-- 1351797369
 ref_6.student_id4) 
                  and (ref_6.ttt XOR
-- 873524566
 ref_6.xxxxxxxx))) 
              and ((1<>1)))) as subq_1
      on ((EXISTS (
            select  
                subq_1.c0 as c0, 
                ref_7.student_id as c1, 
                subq_1.c0 as c2, 
                subq_1.c0 as c3, 
                ref_7.student_id2 as c4, 
                subq_0.c0 as c5, 
                ref_7.student_id as c6, 
                ref_7.student_id3 as c7, 
                subq_0.c0 as c8
              from 
                students as ref_7
              where (select xxxxxxxx from students3)
                   MOD
-- 500618996
 (select ttt from students3)
                  )) 
          and ((select ttt from students3)
               %
-- 1125898167
 (select ttt from students3)
              ))
    on (ref_2.ttt /
-- 1275373743
 ref_1.ttt)
where ref_2.xxxxxxxx ||
-- 76593093
 coalesce(MAKEDATE
-- 76982346
(
      VALUES
-- 571876647
(
        ref_2.ttt),
      ref_2.ttt),
    ref_0.student_id3)