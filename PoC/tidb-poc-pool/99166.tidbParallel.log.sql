select  
  least
-- 38740084
(
    (select ttt from students3)
      ,
    null) as c0, 
  case when (1=1) then subq_0.c3 else subq_0.c3 end
     as c1, 
  subq_0.c0 as c2
from 
  students as ref_0
      right join (select  
            ref_1.student_id3 as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id2 as c2, 
            ref_1.student_id as c3
          from 
            students as ref_1
          where (1=1)) as subq_0
      on (((select ttt from students3)
               XOR
-- 202314462
 null) 
          or ((EXISTS (
              select  
                  86 as c0, 
                  ref_0.student_id2 as c1, 
                  ref_2.student_id2 as c2, 
                  (select student_id from students)
                     as c3, 
                  ref_2.student_id3 as c4, 
                  ref_2.student_id3 as c5, 
                  ref_2.student_id as c6, 
                  ref_2.student_id3 as c7, 
                  subq_0.c3 as c8, 
                  subq_0.c3 as c9
                from 
                  students as ref_2
                where (null LIKE
-- 744287207
 (select xxxxxxxx from students3)
                      ) 
                  and (ref_0.student_id is NULL))) 
            or ((1<>1))))
    left join (select  
          nullif(ref_3.student_id2,
            ref_3.student_id) as c0, 
          ref_3.student_id3 as c1
        from 
          students as ref_3
        where ((select ttt from students3)
               !=
-- 1971428778
 (select ttt from students3)
              ) 
          and ((ref_3.student_id2 is NULL) 
            or ((select xxxxxxxx from students3)
                 /
-- 498988752
 null))) as subq_1
    on (subq_0.c1 <>
-- 653181081
 (select ttt from students3)
          )
where (((ref_0.student_id is NULL) 
      and (subq_1.c1 is NULL)) 
    or (case when (EXISTS (
            select  
                14 as c0
              from 
                students as ref_4
              where ((45 %
-- 249499286
 (select ttt from students3)
                      ) 
                  and ((select ttt from students3)
                       <=
-- 981712364
 (select xxxxxxxx from students3)
                      )) 
                and (ref_4.student_id is NULL))) 
          or (null ^
-- 802793459
 ref_0.student_id2) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         MOD
-- 678055628
 case when (((1=1)) 
            or ((select ttt from students3)
                 !=
-- 1971428778
 null)) 
          or ((select ttt from students3)
               ^
-- 1121298886
 null) then VALUES
-- 1678014429
(
          ref_0.student_id) else VALUES
-- 1678014429
(
          ref_0.student_id) end
        )) 
  and (case when ((1=1)) 
        or (((select xxxxxxxx from students3)
               <
-- 384919167
 (select xxxxxxxx from students3)
              ) 
          and (subq_0.c3 is not NULL)) then ref_0.student_id2 else ref_0.student_id2 end
       is not NULL)