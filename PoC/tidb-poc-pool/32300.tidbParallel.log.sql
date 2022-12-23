select  
  (select student_id from students)
     as c0, 
  (select student_id3 from students)
     as c1, 
  nullif(subq_0.c0,
    subq_0.c0) as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  SLEEP
-- 1353529242
(
    subq_0.c0) as c7, 
  JSON_MERGE
-- 144568612
(
    case when ltrim
-- 803428816
(
          subq_0.c0) /
-- 52165898
 34 then JSON_KEYS
-- 994095022
(
        (select ttt from students3)
          ,
        case when subq_0.c0 >=
-- 335322394
 (select student_id from students)
               then subq_0.c0 else subq_0.c0 end
          ) else JSON_KEYS
-- 994095022
(
        (select ttt from students3)
          ,
        case when subq_0.c0 >=
-- 335322394
 (select student_id from students)
               then subq_0.c0 else subq_0.c0 end
          ) end
      ,
    subq_0.c0) as c8, 
  coalesce(85,
    (select student_id from students)
      ) as c9, 
  subq_0.c0 as c10, 
  57 as c11, 
  (select ttt from students3)
     as c12, 
  (select xxxxxxxx from students3)
     as c13, 
  71 as c14, 
  nullif((select student_id4 from students3)
      ,
    coalesce(CONCAT
-- 2023297005
(
        subq_0.c0,
        subq_0.c0),
      FORMAT
-- 763104635
(
        (select ttt from students3)
          ,
        (select ttt from students3)
          ))) as c15, 
  subq_0.c0 as c16
from 
  (select  
        ref_4.xxxxxxxx as c0
      from 
        students3 as ref_0
              right join students as ref_1
              on (ref_1.student_id ||
-- 544521668
 ref_0.xxxxxxxx)
            left join students3 as ref_2
              left join students as ref_3
              on ((1<>1))
            on ((1=1))
          left join students3 as ref_4
            right join students3 as ref_5
            on (ref_4.student_id4 OR
-- 527281209
 ref_4.student_id4)
          on (ref_1.student_id3 = ref_5.student_id4 )
      where null <>
-- 1819635083
 cot
-- 1201641554
(
          ref_2.ttt)) as subq_0
where case when ((subq_0.c0 *
-- 1307347180
 subq_0.c0) 
        and ((select student_id4 from students3)
             >
-- 2093655353
 coalesce((select ttt from students3)
              ,
            null))) 
      or ((subq_0.c0 is not NULL) 
        and (subq_0.c0 MOD
-- 676184447
 null)) then case when EXISTS (
        select  
            subq_0.c0 as c0
          from 
            students as ref_6
              right join students as ref_7
              on (ref_7.student_id2 is not NULL)
          where (select ttt from students3)
               <
-- 614650272
 (select ttt from students3)
              ) then 76 else 76 end
       else case when EXISTS (
        select  
            subq_0.c0 as c0
          from 
            students as ref_6
              right join students as ref_7
              on (ref_7.student_id2 is not NULL)
          where (select ttt from students3)
               <
-- 614650272
 (select ttt from students3)
              ) then 76 else 76 end
       end
     ^
-- 1819919772
 nullif(nullif(VALUES
-- 322959500
(
        subq_0.c0),
      41),
    case when subq_0.c0 ||
-- 1365173136
 28 then (select student_id from students)
         else (select student_id from students)
         end
      )