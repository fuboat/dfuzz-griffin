select  
  subq_0.c3 as c0, 
  (select ttt from students3)
     as c1, 
  subq_0.c4 as c2, 
  subq_0.c6 as c3, 
  subq_0.c2 as c4, 
  case when subq_0.c3 is not NULL then case when case when (1<>1) then subq_0.c0 else subq_0.c0 end
           AND
-- 669908538
 subq_0.c5 then subq_0.c0 else subq_0.c0 end
       else case when case when (1<>1) then subq_0.c0 else subq_0.c0 end
           AND
-- 669908538
 subq_0.c5 then subq_0.c0 else subq_0.c0 end
       end
     as c5, 
  subq_0.c6 as c6, 
  subq_0.c5 as c7, 
  subq_0.c8 as c8, 
  nullif(subq_0.c10,
    subq_0.c7) as c9, 
  subq_0.c1 as c10, 
  subq_0.c7 as c11, 
  subq_0.c5 as c12, 
  75 as c13, 
  subq_0.c2 as c14, 
  subq_0.c3 as c15, 
  subq_0.c6 as c16, 
  case when subq_0.c5 |
-- 409544918
 subq_0.c0 then subq_0.c8 else subq_0.c8 end
     as c17, 
  subq_0.c1 as c18, 
  subq_0.c1 as c19, 
  subq_0.c3 as c20, 
  subq_0.c6 as c21, 
  subq_0.c4 as c22, 
  subq_0.c5 as c23, 
  subq_0.c4 as c24
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        ref_2.student_id2 as c1, 
        ref_2.student_id3 as c2, 
        ref_2.student_id2 as c3, 
        ref_2.student_id2 as c4, 
        ref_1.xxxxxxxx as c5, 
        (select student_id2 from students)
           as c6, 
        ref_0.student_id2 as c7, 
        ref_1.student_id4 as c8, 
        ref_1.student_id4 as c9, 
        ref_2.student_id as c10
      from 
        students as ref_0
            inner join students3 as ref_1
            on (ref_0.student_id2 >=
-- 1129033333
 ref_0.student_id3)
          right join students as ref_2
          on ((1=1))
      where (ref_1.ttt %
-- 1131176229
 ref_0.student_id3) 
        or (ref_2.student_id is not NULL)) as subq_0
where subq_0.c5 OR
-- 1541027284
 TRUNCATE
-- 495401666
(
    case when (subq_0.c0 is NULL) 
        and ((select ttt from students3)
             LIKE
-- 860516127
 subq_0.c2) then VALUES
-- 2086888837
(
        subq_0.c5) else VALUES
-- 2086888837
(
        subq_0.c5) end
      ,
    nullif(case when nullif((select ttt from students3)
              ,
            (select ttt from students3)
              ) ||
-- 703550253
 (select xxxxxxxx from students3)
             then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      (select ttt from students3)
        ))