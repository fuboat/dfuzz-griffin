select  
  ref_1.student_id as c0, 
  case when subq_1.c3 is NULL then subq_0.c2 else subq_0.c2 end
     as c1, 
  ref_0.student_id2 as c2, 
  subq_0.c4 as c3, 
  atan
-- 924774222
(
    case when subq_1.c9 >
-- 1411154259
 subq_1.c9 then (select ttt from students3)
         else (select ttt from students3)
         end
      ,
    subq_1.c9) as c4, 
  subq_1.c16 as c5, 
  ref_0.student_id as c6, 
  subq_0.c1 as c7, 
  subq_0.c4 as c8, 
  case when (1=1) then subq_0.c10 else subq_0.c10 end
     as c9, 
  ref_1.student_id3 as c10, 
  json_valid
-- 601854194
(
    ref_1.student_id3) as c11, 
  subq_1.c3 as c12, 
  subq_1.c5 as c13, 
  ref_1.student_id3 as c14, 
  subq_0.c3 as c15, 
  subq_1.c2 as c16, 
  subq_1.c10 as c17, 
  subq_0.c10 as c18, 
  subq_1.c3 as c19, 
  ref_1.student_id as c20
from 
  students as ref_0
      right join students as ref_1
      on ((select ttt from students3)
             LIKE
-- 1455590964
 null)
    inner join (select  
            ref_2.student_id as c0, 
            43 as c1, 
            ref_2.student_id3 as c2, 
            ref_2.student_id2 as c3, 
            ref_2.student_id2 as c4, 
            ref_2.student_id2 as c5, 
            ref_2.student_id as c6, 
            ref_2.student_id3 as c7, 
            ref_2.student_id as c8, 
            ref_2.student_id as c9, 
            ref_2.student_id3 as c10
          from 
            students as ref_2
          where null <>
-- 1057467587
 null) as subq_0
      inner join (select distinct 
            ref_5.student_id2 as c0, 
            ref_3.student_id4 as c1, 
            ref_5.student_id as c2, 
            ref_5.student_id3 as c3, 
            ref_5.student_id as c4, 
            ref_4.student_id as c5, 
            ref_5.student_id2 as c6, 
            ref_4.student_id2 as c7, 
            ref_5.student_id2 as c8, 
            ref_3.xxxxxxxx as c9, 
            (select student_id from students)
               as c10, 
            ref_5.student_id2 as c11, 
            ref_5.student_id3 as c12, 
            ref_5.student_id2 as c13, 
            ref_5.student_id3 as c14, 
            ref_5.student_id2 as c15, 
            ref_4.student_id3 as c16
          from 
            students3 as ref_3
              inner join students as ref_4
                inner join students as ref_5
                on (ref_4.student_id = ref_5.student_id )
              on ((ref_3.ttt MOD
-- 1175526309
 ref_5.student_id) 
                  and (ref_5.student_id3 is not NULL))
          where ref_3.ttt <>
-- 1973387981
 ref_3.ttt) as subq_1
      on (null |
-- 1859031536
 subq_1.c8)
    on (subq_1.c11 is NULL)
where VALUES
-- 1261227241
(
    subq_1.c9) OR
-- 318561886
 subq_1.c13