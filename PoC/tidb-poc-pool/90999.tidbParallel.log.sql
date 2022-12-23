select  
  nullif(subq_0.c3,
    subq_0.c4) as c0, 
  subq_0.c3 as c1, 
  subq_0.c4 as c2, 
  subq_0.c3 as c3
from 
  (select  
        ref_0.student_id4 as c0, 
        (select student_id from students)
           as c1, 
        ref_2.student_id3 as c2, 
        ref_2.student_id2 as c3, 
        ref_4.student_id2 as c4
      from 
        students3 as ref_0
          right join students as ref_1
            inner join students as ref_2
              inner join students3 as ref_3
                inner join students as ref_4
                on (ref_4.student_id3 >
-- 535556805
 ref_4.student_id2)
              on ((1<>1))
            on (ref_1.student_id = ref_3.student_id4 )
          on ((ref_3.xxxxxxxx is not NULL) 
              or (ref_3.ttt <>
-- 2122182275
 ref_0.ttt))
      where (ref_1.student_id2 ||
-- 419511818
 ref_4.student_id) 
        or (ref_1.student_id is NULL)) as subq_0
where (case when (subq_0.c4 is NULL) 
        and ((null =
-- 940094764
 (select xxxxxxxx from students3)
              ) 
          or (null &
-- 511066057
 (select xxxxxxxx from students3)
              )) then VALUES
-- 738153978
(
        subq_0.c3) else VALUES
-- 738153978
(
        subq_0.c3) end
       XOR
-- 493379753
 case when subq_0.c0 is NULL then nullif(atan
-- 1744113883
(
          (select xxxxxxxx from students3)
            ,
          subq_0.c1),
        JSON_KEYS
-- 1083504275
(
          case when (select ttt from students3)
                 &&
-- 290283398
 null then (select ttt from students3)
               else (select ttt from students3)
               end
            )) else nullif(atan
-- 1744113883
(
          (select xxxxxxxx from students3)
            ,
          subq_0.c1),
        JSON_KEYS
-- 1083504275
(
          case when (select ttt from students3)
                 &&
-- 290283398
 null then (select ttt from students3)
               else (select ttt from students3)
               end
            )) end
      ) 
  or (subq_0.c2 is NULL)