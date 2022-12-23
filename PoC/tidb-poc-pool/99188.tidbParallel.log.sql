select  
  subq_1.c2 as c0, 
  subq_1.c1 as c1, 
  subq_1.c2 as c2, 
  subq_1.c3 as c3, 
  subq_1.c1 as c4, 
  subq_1.c1 as c5, 
  subq_1.c0 as c6, 
  coalesce(subq_1.c0,
    subq_1.c3) as c7, 
  subq_1.c3 as c8, 
  (select student_id2 from students)
     as c9, 
  case when decode
-- 1337912767
(
        null,
        (select xxxxxxxx from students3)
          ) ^
-- 1312496221
 octet_length
-- 409678971
(
        null) then subq_1.c1 else subq_1.c1 end
     as c10, 
  subq_1.c3 as c11, 
  subq_1.c1 as c12, 
  POWER
-- 265853292
(
    (select xxxxxxxx from students3)
      ,
    subq_1.c0) as c13, 
  nullif(subq_1.c3,
    nullif(97,
      30)) as c14, 
  case when subq_1.c3 is NULL then 20 else 20 end
     as c15, 
  subq_1.c2 as c16, 
  subq_1.c3 as c17, 
  subq_1.c2 as c18, 
  subq_1.c1 as c19
from 
  (select  
        subq_0.c5 as c0, 
        subq_0.c4 as c1, 
        subq_0.c14 as c2, 
        subq_0.c11 as c3
      from 
        (select  
              ref_1.student_id2 as c0, 
              ref_0.student_id4 as c1, 
              ref_1.student_id as c2, 
              ref_0.ttt as c3, 
              ref_0.student_id4 as c4, 
              ref_1.student_id as c5, 
              (select xxxxxxxx from students3)
                 as c6, 
              ref_0.xxxxxxxx as c7, 
              80 as c8, 
              ref_1.student_id3 as c9, 
              ref_0.student_id4 as c10, 
              ref_1.student_id as c11, 
              ref_0.student_id4 as c12, 
              ref_0.ttt as c13, 
              ref_1.student_id2 as c14, 
              ref_0.xxxxxxxx as c15, 
              ref_0.xxxxxxxx as c16, 
              ref_0.student_id4 as c17
            from 
              students3 as ref_0
                left join students as ref_1
                on (((1<>1)) 
                    or (ref_0.xxxxxxxx OR
-- 2060658232
 ref_0.ttt))
            where EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_2.student_id2 as c1
                from 
                  students as ref_2
                where ((ref_0.xxxxxxxx LIKE
-- 2015346099
 ref_2.student_id) 
                    or (ref_0.ttt |
-- 917821083
 ref_0.xxxxxxxx)) 
                  or (((1=1)) 
                    or (ref_1.student_id2 is not NULL)))) as subq_0
      where subq_0.c10 <=
-- 1445450514
 (select ttt from students3)
          ) as subq_1
where (case when (72 is not NULL) 
        or ((1<>1)) then coalesce(repeat
-- 1395249456
(
          86,
          subq_1.c1),
        (select ttt from students3)
          ) else coalesce(repeat
-- 1395249456
(
          86,
          subq_1.c1),
        (select ttt from students3)
          ) end
       =
-- 706669428
 null) 
  or (case when nullif((select ttt from students3)
            ,
          (select ttt from students3)
            ) ^
-- 295681476
 subq_1.c3 then nullif(case when ((subq_1.c1 is NULL) 
              and (subq_1.c3 &
-- 591094320
 (select xxxxxxxx from students3)
                  )) 
            and (null >
-- 1460648496
 null) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        VALUES
-- 106405188
(
          subq_1.c0)) else nullif(case when ((subq_1.c1 is NULL) 
              and (subq_1.c3 &
-- 591094320
 (select xxxxxxxx from students3)
                  )) 
            and (null >
-- 1460648496
 null) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        VALUES
-- 106405188
(
          subq_1.c0)) end
       =
-- 2054421292
 (select xxxxxxxx from students3)
      )