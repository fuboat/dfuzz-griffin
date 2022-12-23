select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2, 
  (select student_id3 from students)
     as c3, 
  case when subq_0.c0 is NULL then subq_0.c0 else subq_0.c0 end
     as c4, 
  subq_0.c1 as c5, 
  subq_0.c1 as c6, 
  subq_0.c1 as c7, 
  CHAR_LENGTH
-- 718171880
(
    case when subq_0.c0 is not NULL then MAKE_SET
-- 1079086480
(
        case when 50 is not NULL then case when subq_0.c0 !=
-- 1730888980
 subq_0.c0 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when subq_0.c0 !=
-- 1730888980
 subq_0.c0 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
          ,
        subq_0.c0) else MAKE_SET
-- 1079086480
(
        case when 50 is not NULL then case when subq_0.c0 !=
-- 1730888980
 subq_0.c0 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when subq_0.c0 !=
-- 1730888980
 subq_0.c0 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
          ,
        subq_0.c0) end
      ) as c8, 
  case when ((1<>1)) 
      and ((select xxxxxxxx from students3)
           |
-- 973130968
 (select xxxxxxxx from students3)
          ) then 64 else 64 end
     as c9, 
  subq_0.c1 as c10, 
  subq_0.c1 as c11, 
  subq_0.c0 as c12, 
  subq_0.c1 as c13, 
  subq_0.c0 as c14, 
  subq_0.c0 as c15, 
  coalesce(subq_0.c1,
    case when (((subq_0.c0 is not NULL) 
            and (subq_0.c1 *
-- 1312033081
 (select xxxxxxxx from students3)
                )) 
          and ((1=1))) 
        and ((select xxxxxxxx from students3)
             &&
-- 468358023
 subq_0.c1) then subq_0.c0 else subq_0.c0 end
      ) as c16
from 
  (select  
        ref_2.student_id as c0, 
        ref_0.student_id3 as c1
      from 
        students as ref_0
          right join students3 as ref_1
            inner join students as ref_2
            on ((ref_2.student_id2 ^
-- 2095255472
 ref_1.xxxxxxxx) 
                or (ref_1.ttt is not NULL))
          on (ref_0.student_id3 = ref_1.student_id4 )
      where ref_1.ttt *
-- 1455660613
 ref_1.xxxxxxxx) as subq_0
where ((case when (select xxxxxxxx from students3)
             XOR
-- 1201145489
 subq_0.c1 then case when (subq_0.c1 is NULL) 
            or (null |
-- 1126737257
 subq_0.c0) then null else null end
           else case when (subq_0.c1 is NULL) 
            or (null |
-- 1126737257
 subq_0.c0) then null else null end
           end
         ||
-- 710214393
 null) 
    and (VALUES
-- 282222754
(
        subq_0.c0) *
-- 1769130908
 (select ttt from students3)
        )) 
  or (case when EXISTS (
        select  
            ref_3.ttt as c0, 
            ref_4.student_id2 as c1, 
            ref_3.xxxxxxxx as c2, 
            subq_0.c0 as c3, 
            ref_4.student_id as c4, 
            ref_3.ttt as c5, 
            subq_0.c1 as c6, 
            ref_6.xxxxxxxx as c7, 
            ref_4.student_id3 as c8, 
            ref_3.student_id4 as c9, 
            subq_0.c1 as c10, 
            47 as c11, 
            ref_5.student_id as c12
          from 
            students3 as ref_3
                inner join students as ref_4
                on ((1<>1))
              inner join students as ref_5
                inner join students3 as ref_6
                on (ref_6.xxxxxxxx <>
-- 691276274
 ref_6.xxxxxxxx)
              on ((1=1))
          where ref_6.ttt |
-- 1287256880
 ref_6.ttt) then case when (1=1) then acos
-- 481429541
(
          null) else acos
-- 481429541
(
          null) end
         else case when (1=1) then acos
-- 481429541
(
          null) else acos
-- 481429541
(
          null) end
         end
       <>
-- 808681861
 nullif((select xxxxxxxx from students3)
        ,
      null))