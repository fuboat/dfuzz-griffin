select  
  JSON_DEPTH
-- 1456935328
(
    case when (select xxxxxxxx from students3)
           ||
-- 1813277136
 ref_1.student_id then subq_2.c0 else subq_2.c0 end
      ) as c0
from 
  (select  
            ref_0.student_id2 as c0
          from 
            students as ref_0
          where (1<>1)) as subq_0
      inner join students as ref_1
        left join (select  
              (select student_id3 from students)
                 as c0, 
              ref_2.student_id3 as c1, 
              ref_2.student_id2 as c2, 
              ref_2.student_id as c3
            from 
              students as ref_2
            where (1<>1)) as subq_1
        on (ref_1.student_id = subq_1.c0 )
      on ((ref_1.student_id is NULL) 
          and ((select xxxxxxxx from students3)
               <>
-- 970894070
 null))
    right join (select  
          ref_3.ttt as c0
        from 
          students3 as ref_3
        where ref_3.student_id4 &
-- 766771789
 ref_3.xxxxxxxx) as subq_2
    on (subq_2.c0 <
-- 221715416
 (select xxxxxxxx from students3)
          )
where sin
-- 19530340
(
    case when (1=1) then RIGHT
-- 366219809
(
        subq_1.c0,
        VALUES
-- 505035157
(
          subq_0.c0)) else RIGHT
-- 366219809
(
        subq_1.c0,
        VALUES
-- 505035157
(
          subq_0.c0)) end
      ) &&
-- 914176848
 case when 3 XOR
-- 1121298886
 subq_2.c0 then AES_DECRYPT
-- 1459249367
(
      null,
      (select xxxxxxxx from students3)
        ) else AES_DECRYPT
-- 1459249367
(
      null,
      (select xxxxxxxx from students3)
        ) end
    