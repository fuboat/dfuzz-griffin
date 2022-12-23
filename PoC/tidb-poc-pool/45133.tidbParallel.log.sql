select  
  nullif(subq_0.c0,
    OCTET_LENGTH
-- 139373295
(
      case when case when subq_0.c0 MOD
-- 965838862
 null then (select student_id from students)
               else (select student_id from students)
               end
             >=
-- 865713968
 (select student_id4 from students3)
             then 81 else 81 end
        )) as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3
from 
  (select  
        FROM_UNIXTIME
-- 1661639052
(
          ref_1.ttt,
          ref_0.student_id4) as c0
      from 
        students3 as ref_0
              left join students3 as ref_1
              on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
            right join students as ref_2
            on (ref_0.student_id4 = ref_2.student_id )
          left join students as ref_3
          on (ref_0.ttt is not NULL)
      where ref_1.xxxxxxxx <>
-- 1230293640
 ref_1.student_id4) as subq_0
where ((subq_0.c0 =
-- 130623136
 case when (select student_id4 from students3)
             AND
-- 190770737
 case when ((((select student_id4 from students3)
                       %
-- 228756837
 6) 
                  and (12 OR
-- 919051904
 (select student_id4 from students3)
                      )) 
                or ((((1=1)) 
                    or ((select xxxxxxxx from students3)
                         <>
-- 1990268425
 subq_0.c0)) 
                  and ((select xxxxxxxx from students3)
                       >=
-- 445173738
 79))) 
              or ((subq_0.c0 is not NULL) 
                or (21 MOD
-- 40360293
 (select student_id from students)
                    )) then null else null end
             then null else null end
        ) 
    and (round
-- 1927451950
(
        VALUES
-- 675150229
(
          subq_0.c0),
        subq_0.c0) LIKE
-- 195678776
 case when (10 >=
-- 840764704
 subq_0.c0) 
          and (subq_0.c0 is not NULL) then case when (select student_id from students)
               %
-- 92295431
 subq_0.c0 then 44 else 44 end
           else case when (select student_id from students)
               %
-- 92295431
 subq_0.c0 then 44 else 44 end
           end
        )) 
  and ((92 <
-- 898955126
 (select xxxxxxxx from students3)
        ) 
    or (((subq_0.c0 is NULL) 
        and (((EXISTS (
              select  
                  ref_4.xxxxxxxx as c0, 
                  subq_0.c0 as c1, 
                  ref_4.ttt as c2, 
                  ref_4.student_id4 as c3, 
                  ref_4.ttt as c4, 
                  ref_4.ttt as c5, 
                  ref_4.ttt as c6, 
                  subq_0.c0 as c7, 
                  subq_0.c0 as c8, 
                  subq_0.c0 as c9, 
                  ref_4.xxxxxxxx as c10, 
                  ref_4.xxxxxxxx as c11
                from 
                  students3 as ref_4
                where ref_4.xxxxxxxx <
-- 57079567
 ref_4.xxxxxxxx)) 
            and ((select student_id4 from students3)
                 |
-- 324295909
 subq_0.c0)) 
          or (subq_0.c0 >
-- 1188054990
 (select xxxxxxxx from students3)
              ))) 
      or (nullif((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) >
-- 226510302
 subq_0.c0)))