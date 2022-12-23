select  
  subq_1.c7 as c0, 
  (select student_id4 from students3)
     as c1, 
  subq_2.c0 as c2, 
  subq_2.c1 as c3, 
  subq_1.c12 as c4, 
  subq_2.c0 as c5
from 
  (select  
          case when (1=1) then subq_0.c1 else subq_0.c1 end
             as c0, 
          44 as c1, 
          subq_0.c2 as c2, 
          subq_0.c3 as c3, 
          subq_0.c0 as c4, 
          (select student_id3 from students)
             as c5, 
          subq_0.c1 as c6, 
          subq_0.c1 as c7, 
          subq_0.c4 as c8, 
          subq_0.c0 as c9, 
          subq_0.c1 as c10, 
          (select student_id4 from students3)
             as c11, 
          case when null XOR
-- 1025125849
 (select student_id from students)
                 then subq_0.c1 else subq_0.c1 end
             as c12
        from 
          (select  
                ref_0.student_id2 as c0, 
                48 as c1, 
                ref_0.student_id3 as c2, 
                ref_0.student_id3 as c3, 
                ref_0.student_id3 as c4
              from 
                students as ref_0
              where null <>
-- 1776808933
 null) as subq_0
        where subq_0.c4 <
-- 968338082
 case when subq_0.c4 is NULL then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) as subq_1
    left join (select  
          ref_2.student_id4 as c0, 
          ref_1.student_id2 as c1
        from 
          students as ref_1
            left join students3 as ref_2
            on (ref_2.ttt MOD
-- 1433102829
 null)
        where ref_1.student_id *
-- 1622597488
 ref_2.xxxxxxxx) as subq_2
    on ((select ttt from students3)
           OR
-- 1874799051
 (select xxxxxxxx from students3)
          )
where (((select ttt from students3)
         >
-- 446340713
 nullif(null,
        (select xxxxxxxx from students3)
          )) 
    and (case when TIME_FORMAT
-- 902863873
(
            (select xxxxxxxx from students3)
              ,
            subq_1.c11) >
-- 1682085273
 null then atan
-- 1036772582
(
          subq_1.c4,
          case when (null <
-- 502278611
 subq_1.c7) 
              or ((select xxxxxxxx from students3)
                   MOD
-- 2016764524
 null) then null else null end
            ) else atan
-- 1036772582
(
          subq_1.c4,
          case when (null <
-- 502278611
 subq_1.c7) 
              or ((select xxxxxxxx from students3)
                   MOD
-- 2016764524
 null) then null else null end
            ) end
         &&
-- 402724286
 POWER
-- 1912802551
(
        null,
        case when (((1<>1)) 
              and (subq_2.c1 is not NULL)) 
            and ((((select xxxxxxxx from students3)
                     <
-- 654887343
 null) 
                or (subq_1.c7 !=
-- 1967513926
 subq_1.c10)) 
              and (subq_1.c12 AND
-- 661761152
 null)) then null else null end
          ))) 
  or ((select ttt from students3)
       <
-- 1351797369
 VALUES
-- 571876647
(
      subq_1.c0))