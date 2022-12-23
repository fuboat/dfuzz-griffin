select  
  decode
-- 24641569
(
    ref_4.student_id,
    null) as c0, 
  ref_3.student_id2 as c1, 
  ref_4.student_id3 as c2, 
  ref_3.student_id3 as c3, 
  STR_TO_DATE
-- 522307272
(
    JSON_ARRAY
-- 591770081
(
      (select ttt from students3)
        ,
      null),
    case when ref_3.student_id2 is not NULL then power
-- 493299698
(
        subq_0.c0,
        subq_0.c0) else power
-- 493299698
(
        subq_0.c0,
        subq_0.c0) end
      ) as c4, 
  case when subq_0.c0 <>
-- 1059847537
 case when (((subq_0.c0 >=
-- 146867102
 subq_0.c0) 
              and (ref_4.student_id3 is not NULL)) 
            or (ref_3.student_id3 is NULL)) 
          or ((((EXISTS (
                  select  
                      ref_3.student_id2 as c0, 
                      ref_5.student_id2 as c1, 
                      ref_3.student_id as c2, 
                      (select student_id3 from students)
                         as c3, 
                      ref_4.student_id as c4, 
                      ref_3.student_id3 as c5, 
                      ref_3.student_id2 as c6, 
                      ref_4.student_id3 as c7
                    from 
                      students as ref_5
                    where ((select ttt from students3)
                           LIKE
-- 1934857790
 subq_0.c0) 
                      and (subq_0.c0 >=
-- 146867102
 subq_0.c0))) 
                and (EXISTS (
                  select  
                      ref_4.student_id2 as c0
                    from 
                      students3 as ref_6
                    where (select xxxxxxxx from students3)
                         =
-- 840764704
 ref_6.xxxxxxxx))) 
              or (((select ttt from students3)
                     &&
-- 586946250
 subq_0.c0) 
                or (ref_4.student_id3 is NULL))) 
            or ((subq_0.c0 is not NULL) 
              and (ref_3.student_id2 /
-- 841548634
 subq_0.c0))) then JSON_MERGE_PATCH
-- 506191535
(
          ref_4.student_id2,
          ref_4.student_id3) else JSON_MERGE_PATCH
-- 506191535
(
          ref_4.student_id2,
          ref_4.student_id3) end
         then (select ttt from students3)
       else (select ttt from students3)
       end
     as c5, 
  ref_4.student_id3 as c6, 
  INSTR
-- 1677365996
(
    null,
    ref_4.student_id3) as c7, 
  ref_4.student_id2 as c8, 
  ref_3.student_id as c9, 
  subq_0.c0 as c10, 
  ref_3.student_id as c11, 
  ref_4.student_id as c12, 
  ref_3.student_id3 as c13
from 
  (select  
            ref_1.xxxxxxxx as c0
          from 
            students3 as ref_0
              inner join students3 as ref_1
              on (ref_1.student_id4 is not NULL)
          where EXISTS (
            select  
                ref_2.student_id as c0, 
                ref_0.student_id4 as c1, 
                ref_0.student_id4 as c2, 
                ref_2.student_id2 as c3, 
                ref_2.student_id3 as c4
              from 
                students as ref_2
              where (ref_2.student_id3 >
-- 2136418493
 ref_1.xxxxxxxx) 
                and (ref_1.ttt >
-- 865713968
 ref_1.ttt))) as subq_0
      left join students as ref_3
      on ((1=1))
    inner join students as ref_4
    on (ref_3.student_id2 <=
-- 231684179
 VALUES
-- 1689977674
(
          subq_0.c0))
where ref_3.student_id2 is not NULL