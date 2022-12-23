select  
  ref_2.student_id3 as c0, 
  coalesce(nullif(subq_0.c0,
      JSON_MERGE_PRESERVE
-- 729238311
(
        case when (select student_id4 from students3)
               ||
-- 1183874026
 null then subq_0.c0 else subq_0.c0 end
          ,
        null)),
    ref_2.student_id3) as c1, 
  ref_2.student_id2 as c2, 
  ref_2.student_id as c3, 
  JSON_PRETTY
-- 1643465974
(
    nullif((select ttt from students3)
        ,
      case when (ref_2.student_id2 >=
-- 418775270
 subq_1.c0) 
          or (ref_2.student_id3 is NULL) then null else null end
        )) as c4, 
  subq_1.c0 as c5, 
  ref_2.student_id as c6, 
  subq_0.c0 as c7, 
  case when (select xxxxxxxx from students3)
         OR
-- 1223650303
 subq_1.c0 then ref_2.student_id2 else ref_2.student_id2 end
     as c8, 
  subq_1.c0 as c9, 
  case when case when (subq_1.c0 is NULL) 
          or (EXISTS (
            select  
                ref_2.student_id as c0
              from 
                students as ref_3
              where (1<>1))) then null else null end
         <>
-- 148218652
 null then subq_0.c0 else subq_0.c0 end
     as c10, 
  subq_0.c0 as c11, 
  subq_0.c1 as c12, 
  case when null >=
-- 370751884
 null then JSON_MERGE_PRESERVE
-- 1105304130
(
      ref_2.student_id2,
      (select ttt from students3)
        ) else JSON_MERGE_PRESERVE
-- 1105304130
(
      ref_2.student_id2,
      (select ttt from students3)
        ) end
     as c13, 
  ref_2.student_id3 as c14, 
  (select xxxxxxxx from students3)
     as c15, 
  ref_2.student_id as c16, 
  ref_2.student_id2 as c17, 
  subq_1.c0 as c18, 
  26 as c19, 
  subq_0.c1 as c20
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id as c1
          from 
            students as ref_0
          where (1=1)) as subq_0
      right join (select  
            ref_1.student_id3 as c0, 
            ref_1.student_id2 as c1
          from 
            students as ref_1
          where null !=
-- 1098526873
 ref_1.student_id) as subq_1
      on ((((select ttt from students3)
                 OR
-- 111343390
 subq_0.c1) 
            or (subq_1.c1 ^
-- 243678075
 null)) 
          and (70 is not NULL))
    left join students as ref_2
    on (((select xxxxxxxx from students3)
             <=
-- 354092234
 subq_1.c0) 
        and (subq_0.c0 /
-- 1952822940
 case when null <=
-- 2111080261
 96 then (select ttt from students3)
               else (select ttt from students3)
               end
            ))
where ((1=1)) 
  and (VALUES
-- 546299808
(
      subq_1.c0) ||
-- 1346293807
 subq_0.c0)