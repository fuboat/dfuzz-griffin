select  
  case when case when (((1<>1)) 
            and (subq_0.c1 is not NULL)) 
          or (subq_1.c0 <>
-- 1181749323
 subq_2.c6) then subq_2.c10 else subq_2.c10 end
         is NULL then subq_1.c1 else subq_1.c1 end
     as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2, 
  6 as c3, 
  subq_1.c2 as c4
from 
  (select  
            41 as c0, 
            ref_0.xxxxxxxx as c1
          from 
            students3 as ref_0
          where ref_0.ttt LIKE
-- 1043923235
 ref_0.ttt) as subq_0
      right join (select  
            (select ttt from students3)
               as c0, 
            ref_1.student_id3 as c1, 
            ref_1.student_id3 as c2, 
            ref_2.student_id4 as c3, 
            ref_1.student_id as c4, 
            ref_1.student_id as c5, 
            (select student_id3 from students)
               as c6, 
            ref_2.student_id4 as c7
          from 
            students as ref_1
              left join students3 as ref_2
              on (((select ttt from students3)
                       |
-- 662197019
 14) 
                  or (ref_2.xxxxxxxx *
-- 556273417
 ref_2.xxxxxxxx))
          where (1=1)) as subq_1
      on (subq_0.c1 |
-- 289073017
 subq_1.c0)
    inner join (select  
          ref_3.student_id as c0, 
          ref_3.student_id3 as c1, 
          ref_3.student_id as c2, 
          ref_3.student_id3 as c3, 
          ref_3.student_id as c4, 
          ref_3.student_id2 as c5, 
          ref_3.student_id as c6, 
          ref_3.student_id2 as c7, 
          ref_3.student_id3 as c8, 
          ref_3.student_id2 as c9, 
          ref_3.student_id3 as c10, 
          ref_3.student_id as c11, 
          ref_3.student_id2 as c12, 
          61 as c13
        from 
          students as ref_3
        where EXISTS (
          select  
              ref_3.student_id3 as c0, 
              ref_3.student_id2 as c1, 
              ref_4.student_id2 as c2, 
              ref_4.student_id2 as c3, 
              (select student_id3 from students)
                 as c4
            from 
              students as ref_4
            where ref_4.student_id ^
-- 793832618
 (select ttt from students3)
                )) as subq_2
    on (subq_1.c1 ||
-- 594244402
 case when (select ttt from students3)
               =
-- 1426476964
 (select student_id from students)
               then subq_0.c1 else subq_0.c1 end
          )
where VALUES
-- 516122982
(
    subq_0.c1) |
-- 220040065
 case when subq_1.c0 XOR
-- 204431165
 subq_2.c2 then subq_1.c0 else subq_1.c0 end
    