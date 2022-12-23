select  
  (select student_id3 from students)
     as c0, 
  subq_0.c2 as c1, 
  case when (select xxxxxxxx from students3)
         ^
-- 1894519218
 log
-- 243770387
(
        subq_0.c0,
        subq_0.c0) then subq_1.c1 else subq_1.c1 end
     as c2, 
  64 as c3
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.student_id4 as c1, 
          case when ref_0.ttt OR
-- 1156541312
 ref_0.student_id4 then ref_0.student_id4 else ref_0.student_id4 end
             as c2
        from 
          students3 as ref_0
        where ref_0.student_id4 <=
-- 1402586708
 ref_0.ttt) as subq_0
    right join (select  
            ref_1.student_id4 as c0, 
            ref_1.student_id4 as c1
          from 
            students3 as ref_1
          where ref_1.xxxxxxxx <>
-- 1295166342
 (select xxxxxxxx from students3)
              ) as subq_1
      inner join students as ref_2
      on (subq_1.c1 = ref_2.student_id )
    on ((ref_2.student_id2 is not NULL) 
        or ((ref_2.student_id2 is not NULL) 
          and ((subq_1.c1 =
-- 1065311705
 (select ttt from students3)
                ) 
            and (((((1=1)) 
                  and (null <
-- 1789376348
 subq_0.c0)) 
                or ((1=1))) 
              or ((1<>1))))))
where (ref_2.student_id2 is not NULL) 
  and ((nullif((select xxxxxxxx from students3)
          ,
        null) %
-- 1100661313
 case when LAST_INSERT_ID
-- 2131953877
(
            subq_1.c1) is NULL then case when ((1=1)) 
            or (null XOR
-- 1943003493
 subq_0.c0) then greatest
-- 1369221236
(
            subq_0.c0,
            subq_0.c0) else greatest
-- 1369221236
(
            subq_0.c0,
            subq_0.c0) end
           else case when ((1=1)) 
            or (null XOR
-- 1943003493
 subq_0.c0) then greatest
-- 1369221236
(
            subq_0.c0,
            subq_0.c0) else greatest
-- 1369221236
(
            subq_0.c0,
            subq_0.c0) end
           end
        ) 
    or (case when JSON_EXTRACT
-- 981512505
(
            null,
            subq_0.c0) <
-- 1034949299
 subq_0.c1 then null else null end
         <=
-- 1776808933
 VALUES
-- 1777322269
(
        ref_2.student_id3)))