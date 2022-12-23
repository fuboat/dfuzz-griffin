select  
  CHAR
-- 608162188
(
    subq_1.c0,
    case when (((select student_id4 from students3)
               %
-- 58380059
 null) 
          or (EXISTS (
            select  
                ref_5.ttt as c0, 
                53 as c1, 
                subq_1.c0 as c2, 
                subq_1.c0 as c3, 
                ref_5.student_id4 as c4
              from 
                students3 as ref_5
              where ref_5.ttt |
-- 1459241406
 (select xxxxxxxx from students3)
                  ))) 
        or (((select student_id4 from students3)
               %
-- 58380059
 (select ttt from students3)
              ) 
          and (EXISTS (
            select  
                ref_6.student_id2 as c0, 
                ref_6.student_id as c1, 
                subq_1.c0 as c2
              from 
                students as ref_6
              where EXISTS (
                select  
                    ref_6.student_id2 as c0, 
                    subq_1.c0 as c1, 
                    subq_1.c0 as c2
                  from 
                    students3 as ref_7
                  where (((select ttt from students3)
                           >=
-- 109739468
 (select student_id4 from students3)
                          ) 
                      and (subq_1.c0 >
-- 286778174
 ref_7.ttt)) 
                    or (ref_7.xxxxxxxx >
-- 286778174
 ref_7.ttt))))) then 47 else 47 end
      ) as c0, 
  subq_1.c0 as c1, 
  subq_1.c0 as c2, 
  coalesce(subq_1.c0,
    subq_1.c0) as c3, 
  subq_1.c0 as c4, 
  case when (62 is NULL) 
      and (EXISTS (
        select  
            subq_1.c0 as c0, 
            subq_1.c0 as c1, 
            subq_1.c0 as c2, 
            ref_8.xxxxxxxx as c3, 
            ref_8.student_id4 as c4, 
            ref_8.student_id4 as c5, 
            subq_1.c0 as c6, 
            ref_8.student_id4 as c7, 
            ref_8.student_id4 as c8, 
            33 as c9, 
            ref_8.ttt as c10, 
            ref_8.xxxxxxxx as c11, 
            ref_8.ttt as c12, 
            ref_8.xxxxxxxx as c13, 
            subq_1.c0 as c14, 
            (select xxxxxxxx from students3)
               as c15, 
            subq_1.c0 as c16
          from 
            students3 as ref_8
          where (ref_8.ttt &
-- 1867199996
 ref_8.xxxxxxxx) 
            or (EXISTS (
              select  
                  ref_8.xxxxxxxx as c0, 
                  ref_8.ttt as c1, 
                  (select student_id2 from students)
                     as c2, 
                  ref_9.student_id2 as c3, 
                  ref_8.ttt as c4, 
                  ref_8.xxxxxxxx as c5, 
                  ref_8.xxxxxxxx as c6, 
                  ref_9.student_id2 as c7, 
                  ref_9.student_id as c8, 
                  subq_1.c0 as c9, 
                  ref_9.student_id3 as c10, 
                  subq_1.c0 as c11, 
                  subq_1.c0 as c12, 
                  subq_1.c0 as c13, 
                  subq_1.c0 as c14, 
                  subq_1.c0 as c15, 
                  ref_8.ttt as c16, 
                  ref_8.xxxxxxxx as c17, 
                  subq_1.c0 as c18, 
                  subq_1.c0 as c19
                from 
                  students as ref_9
                where ref_8.student_id4 LIKE
-- 2097733858
 ref_8.ttt)))) then (select student_id4 from students3)
       else (select student_id4 from students3)
       end
     as c5, 
  subq_1.c0 as c6, 
  subq_1.c0 as c7, 
  subq_1.c0 as c8, 
  subq_1.c0 as c9, 
  subq_1.c0 as c10, 
  subq_1.c0 as c11, 
  subq_1.c0 as c12, 
  subq_1.c0 as c13
from 
  (select  
        ref_2.xxxxxxxx as c0
      from 
        (select  
                (select student_id3 from students)
                   as c0, 
                ref_0.student_id as c1
              from 
                students as ref_0
              where (1=1)) as subq_0
          right join students as ref_1
              right join students3 as ref_2
              on (ref_1.student_id3 = ref_2.student_id4 )
            right join students3 as ref_3
              left join students3 as ref_4
              on (ref_4.xxxxxxxx MOD
-- 1788637902
 ref_3.xxxxxxxx)
            on (ref_3.ttt &
-- 1867199996
 ref_2.xxxxxxxx)
          on ((1<>1))
      where (ref_1.student_id3 is NULL) 
        and (subq_0.c0 AND
-- 1459060366
 ref_3.ttt)) as subq_1
where (select student_id4 from students3)
     &
-- 1978704387
 case when (case when (select student_id from students)
               >
-- 2090116239
 subq_1.c0 then VALUES
-- 1710275443
(
            subq_1.c0) else VALUES
-- 1710275443
(
            subq_1.c0) end
           =
-- 1252098170
 null) 
      and ((1=1)) then (select ttt from students3)
       else (select ttt from students3)
       end
    