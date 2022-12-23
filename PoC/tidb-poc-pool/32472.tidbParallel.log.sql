select  
  case when case when subq_1.c2 is not NULL then case when subq_1.c1 >=
-- 797639989
 (select student_id from students)
               then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when subq_1.c1 >=
-- 797639989
 (select student_id from students)
               then (select ttt from students3)
             else (select ttt from students3)
             end
           end
         OR
-- 653278128
 subq_1.c2 then subq_1.c3 else subq_1.c3 end
     as c0, 
  subq_1.c3 as c1, 
  subq_1.c3 as c2, 
  subq_1.c3 as c3, 
  subq_1.c3 as c4, 
  subq_1.c3 as c5
from 
  (select  
        case when (subq_0.c2 ||
-- 1065713298
 subq_0.c1) 
            or (null =
-- 791017981
 subq_0.c1) then subq_0.c1 else subq_0.c1 end
           as c0, 
        subq_0.c1 as c1, 
        subq_0.c0 as c2, 
        subq_0.c0 as c3
      from 
        (select  
              ref_0.xxxxxxxx as c0, 
              (select student_id3 from students)
                 as c1, 
              ref_0.xxxxxxxx as c2
            from 
              students3 as ref_0
                right join students3 as ref_1
                  inner join students as ref_2
                  on ((((select xxxxxxxx from students3)
                             is NULL) 
                        or (((1=1)) 
                          and (ref_1.xxxxxxxx <=
-- 761970143
 ref_1.student_id4))) 
                      or (ref_1.ttt ||
-- 2087278703
 ref_2.student_id2))
                on (ref_2.student_id is not NULL)
            where (ref_0.ttt is NULL) 
              and (ref_2.student_id >
-- 463922151
 ref_1.student_id4)) as subq_0
      where EXISTS (
        select  
            ref_4.student_id as c0
          from 
            students3 as ref_3
                inner join students as ref_4
                on (((ref_3.student_id4 is not NULL) 
                      or (ref_4.student_id2 %
-- 614318431
 ref_3.ttt)) 
                    or (((((1<>1)) 
                          or (ref_3.ttt &&
-- 1481008852
 ref_3.student_id4)) 
                        or (ref_3.ttt |
-- 1335008207
 ref_3.ttt)) 
                      and (ref_3.ttt is not NULL)))
              inner join students3 as ref_5
              on (((1=1)) 
                  and ((1=1)))
          where subq_0.c1 <>
-- 1914586839
 (select ttt from students3)
              )) as subq_1
where case when subq_1.c2 *
-- 1395085159
 subq_1.c0 then null else null end
     !=
-- 2123023919
 nullif(coalesce(null,
      concat
-- 244719409
(
        subq_1.c2,
        subq_1.c0)),
    nullif(case when (select ttt from students3)
             >
-- 133337946
 case when (1<>1) then (select ttt from students3)
               else (select ttt from students3)
               end
             then VALUES
-- 786890817
(
          subq_1.c0) else VALUES
-- 786890817
(
          subq_1.c0) end
        ,
      FORMAT_BYTES
-- 733468821
(
        subq_1.c1)))