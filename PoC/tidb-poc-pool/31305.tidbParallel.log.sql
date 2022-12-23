select  
  subq_0.c1 as c0, 
  MOD
-- 843886978
(
    subq_0.c1,
    case when subq_0.c1 *
-- 1409959708
 (select student_id4 from students3)
           then nullif((select student_id from students)
          ,
        case when subq_0.c5 is not NULL then (select student_id from students)
             else (select student_id from students)
             end
          ) else nullif((select student_id from students)
          ,
        case when subq_0.c5 is not NULL then (select student_id from students)
             else (select student_id from students)
             end
          ) end
      ) as c1, 
  case when (((select student_id4 from students3)
             <>
-- 1856669179
 subq_0.c4) 
        and ((subq_0.c5 >=
-- 982936784
 subq_0.c3) 
          and (((select ttt from students3)
                 MOD
-- 1866000081
 31) 
            or ((1<>1))))) 
      or (subq_0.c3 is not NULL) then subq_0.c4 else subq_0.c4 end
     as c2, 
  subq_0.c3 as c3, 
  subq_0.c5 as c4, 
  subq_0.c4 as c5, 
  56 as c6, 
  (select student_id4 from students3)
     as c7, 
  case when case when subq_0.c5 is not NULL then case when subq_0.c2 is not NULL then case when subq_0.c4 >
-- 452867621
 (select ttt from students3)
                 then 9 else 9 end
             else case when subq_0.c4 >
-- 452867621
 (select ttt from students3)
                 then 9 else 9 end
             end
           else case when subq_0.c2 is not NULL then case when subq_0.c4 >
-- 452867621
 (select ttt from students3)
                 then 9 else 9 end
             else case when subq_0.c4 >
-- 452867621
 (select ttt from students3)
                 then 9 else 9 end
             end
           end
         LIKE
-- 1472576335
 subq_0.c0 then subq_0.c1 else subq_0.c1 end
     as c8, 
  subq_0.c3 as c9, 
  subq_0.c0 as c10, 
  subq_0.c2 as c11, 
  subq_0.c5 as c12, 
  subq_0.c0 as c13
from 
  (select  
        ref_1.ttt as c0, 
        ref_6.ttt as c1, 
        QUOTE
-- 1151572322
(
          ref_1.student_id4) as c2, 
        ref_1.ttt as c3, 
        ref_3.xxxxxxxx as c4, 
        ref_3.ttt as c5
      from 
        students as ref_0
          right join students3 as ref_1
            left join students3 as ref_2
              right join students3 as ref_3
                  inner join students as ref_4
                  on (ref_4.student_id3 is not NULL)
                inner join students3 as ref_5
                  inner join students3 as ref_6
                  on (ref_5.ttt AND
-- 1448703729
 ref_5.xxxxxxxx)
                on (ref_3.student_id4 = ref_5.student_id4 )
              on ((ref_2.student_id4 is not NULL) 
                  and (ref_6.xxxxxxxx &&
-- 160051528
 ref_5.xxxxxxxx))
            on (ref_2.ttt <=
-- 1569229320
 ref_2.student_id4)
          on (ref_5.xxxxxxxx &
-- 1036140795
 ref_5.student_id4)
      where ref_6.ttt <=
-- 745425661
 ref_5.ttt) as subq_0
where (subq_0.c0 MOD
-- 1866000081
 case when subq_0.c4 !=
-- 336465782
 subq_0.c3 then case when subq_0.c4 LIKE
-- 733053144
 subq_0.c0 then VALUES
-- 1778818446
(
          subq_0.c5) else VALUES
-- 1778818446
(
          subq_0.c5) end
         else case when subq_0.c4 LIKE
-- 733053144
 subq_0.c0 then VALUES
-- 1778818446
(
          subq_0.c5) else VALUES
-- 1778818446
(
          subq_0.c5) end
         end
      ) 
  or ((subq_0.c1 &&
-- 1194953865
 subq_0.c4) 
    or (subq_0.c4 &&
-- 1255179497
 subq_0.c5))