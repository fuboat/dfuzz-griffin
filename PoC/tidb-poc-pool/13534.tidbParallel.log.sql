select  
  coalesce(case when subq_0.c1 ^
-- 1190668363
 null then subq_0.c4 else subq_0.c4 end
      ,
    subq_0.c3) as c0, 
  subq_0.c0 as c1, 
  subq_0.c2 as c2, 
  (select student_id3 from students)
     as c3
from 
  (select  
        ref_1.student_id as c0, 
        ref_0.student_id3 as c1, 
        ref_0.student_id as c2, 
        ref_2.student_id2 as c3, 
        ref_2.student_id2 as c4, 
        (select xxxxxxxx from students3)
           as c5
      from 
        students as ref_0
            right join students as ref_1
            on ((select xxxxxxxx from students3)
                   >=
-- 150517567
 (select xxxxxxxx from students3)
                  )
          inner join students as ref_2
          on (ref_1.student_id is NULL)
      where (select ttt from students3)
           <>
-- 404158660
 case when ((1<>1)) 
            and ((74 is not NULL) 
              and ((select ttt from students3)
                   ||
-- 257675105
 ref_1.student_id3)) then ref_1.student_id else ref_1.student_id end
          ) as subq_0
where ((1=1)) 
  or ((VALUES
-- 326127303
(
        subq_0.c5) ^
-- 2077211388
 FIND_IN_SET
-- 2094613281
(
        (select xxxxxxxx from students3)
          ,
        subq_0.c5)) 
    and (case when (subq_0.c5 is NULL) 
          or (subq_0.c2 LIKE
-- 1380171692
 subq_0.c4) then null else null end
         !=
-- 1804289383
 FIELD
-- 1051402293
(
        subq_0.c5,
        subq_0.c5)))