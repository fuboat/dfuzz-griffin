select  
  subq_0.c1 as c0, 
  subq_0.c2 as c1, 
  subq_0.c1 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  case when BIT_LENGTH
-- 996970046
(
        90) LIKE
-- 1463845539
 BENCHMARK
-- 2084637082
(
        (select xxxxxxxx from students3)
          ,
        encode
-- 176111696
(
          (select xxxxxxxx from students3)
            ,
          (select ttt from students3)
            )) then case when null *
-- 362740180
 null then (select ttt from students3)
         else (select ttt from students3)
         end
       else case when null *
-- 362740180
 null then (select ttt from students3)
         else (select ttt from students3)
         end
       end
     as c6, 
  (select xxxxxxxx from students3)
     as c7, 
  subq_0.c2 as c8, 
  subq_0.c1 as c9, 
  subq_0.c0 as c10, 
  subq_0.c2 as c11, 
  subq_0.c2 as c12, 
  case when ((select xxxxxxxx from students3)
           <
-- 511850119
 subq_0.c1) 
      and ((select student_id4 from students3)
           /
-- 1311824334
 (select xxxxxxxx from students3)
          ) then nullif(subq_0.c2,
      coalesce(case when ((select ttt from students3)
                 ^
-- 1450782831
 subq_0.c2) 
            or (EXISTS (
              select  
                  subq_0.c0 as c0, 
                  ref_4.student_id3 as c1, 
                  subq_0.c1 as c2, 
                  ref_4.student_id3 as c3, 
                  2 as c4, 
                  subq_0.c0 as c5, 
                  subq_0.c1 as c6, 
                  ref_4.student_id3 as c7, 
                  ref_4.student_id2 as c8, 
                  subq_0.c0 as c9, 
                  subq_0.c2 as c10, 
                  5 as c11
                from 
                  students as ref_4
                where (1=1))) then (select student_id from students)
             else (select student_id from students)
             end
          ,
        DATE_FORMAT
-- 1476989827
(
          null,
          OCTET_LENGTH
-- 1754166027
(
            subq_0.c1)))) else nullif(subq_0.c2,
      coalesce(case when ((select ttt from students3)
                 ^
-- 1450782831
 subq_0.c2) 
            or (EXISTS (
              select  
                  subq_0.c0 as c0, 
                  ref_4.student_id3 as c1, 
                  subq_0.c1 as c2, 
                  ref_4.student_id3 as c3, 
                  2 as c4, 
                  subq_0.c0 as c5, 
                  subq_0.c1 as c6, 
                  ref_4.student_id3 as c7, 
                  ref_4.student_id2 as c8, 
                  subq_0.c0 as c9, 
                  subq_0.c2 as c10, 
                  5 as c11
                from 
                  students as ref_4
                where (1=1))) then (select student_id from students)
             else (select student_id from students)
             end
          ,
        DATE_FORMAT
-- 1476989827
(
          null,
          OCTET_LENGTH
-- 1754166027
(
            subq_0.c1)))) end
     as c13, 
  subq_0.c0 as c14, 
  subq_0.c0 as c15, 
  subq_0.c2 as c16, 
  subq_0.c2 as c17, 
  21 as c18, 
  (select student_id from students)
     as c19, 
  subq_0.c2 as c20, 
  23 as c21
from 
  (select  
        ref_3.student_id as c0, 
        72 as c1, 
        ref_0.student_id2 as c2
      from 
        students as ref_0
          left join students as ref_1
            right join students3 as ref_2
              right join students as ref_3
              on ((1=1))
            on (ref_3.student_id2 is NULL)
          on (null &&
-- 1065953055
 ref_2.ttt)
      where (ref_2.ttt LIKE
-- 965838862
 ref_2.xxxxxxxx) 
        and (ref_0.student_id2 is NULL)) as subq_0
where subq_0.c1 >=
-- 263847379
 log
-- 956785692
(
    case when coalesce((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) =
-- 1750946360
 case when ((1=1)) 
            and ((subq_0.c2 is not NULL) 
              or ((1<>1))) then null else null end
           then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ,
    case when VALUES
-- 1543052014
(
          subq_0.c2) %
-- 1023421465
 null then null else null end
      )