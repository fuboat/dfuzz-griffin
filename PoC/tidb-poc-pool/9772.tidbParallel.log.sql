select  
  subq_1.c0 as c0, 
  case when 77 &
-- 491705403
 coalesce(9,
        case when (1<>1) then case when EXISTS (
              select  
                  ref_3.xxxxxxxx as c0
                from 
                  students3 as ref_3
                where ref_3.xxxxxxxx !=
-- 1801979802
 ref_3.xxxxxxxx) then (select student_id from students)
               else (select student_id from students)
               end
             else case when EXISTS (
              select  
                  ref_3.xxxxxxxx as c0
                from 
                  students3 as ref_3
                where ref_3.xxxxxxxx !=
-- 1801979802
 ref_3.xxxxxxxx) then (select student_id from students)
               else (select student_id from students)
               end
             end
          ) then subq_1.c0 else subq_1.c0 end
     as c1, 
  nullif(subq_1.c0,
    subq_1.c0) as c2, 
  subq_1.c2 as c3
from 
  (select  
        ref_0.ttt as c0, 
        subq_0.c3 as c1, 
        ref_0.ttt as c2
      from 
        students3 as ref_0
          left join (select  
                ref_1.student_id4 as c0, 
                ref_2.student_id as c1, 
                ref_2.student_id as c2, 
                ref_1.ttt as c3, 
                ref_2.student_id as c4, 
                ref_1.student_id4 as c5, 
                (select student_id3 from students)
                   as c6, 
                ref_1.xxxxxxxx as c7, 
                ref_1.student_id4 as c8, 
                ref_1.xxxxxxxx as c9, 
                ref_2.student_id2 as c10, 
                ref_2.student_id2 as c11, 
                ref_1.ttt as c12, 
                ref_2.student_id as c13
              from 
                students3 as ref_1
                  left join students as ref_2
                  on ((1=1))
              where ((1<>1)) 
                and (ref_1.ttt %
-- 1914544919
 ref_1.xxxxxxxx)) as subq_0
          on (subq_0.c6 ^
-- 410228794
 ref_0.ttt)
      where (1=1)) as subq_1
where case when (select xxxxxxxx from students3)
         <
-- 1285228804
 (select student_id from students)
         then case when ((select xxxxxxxx from students3)
             <>
-- 1237379107
 subq_1.c0) 
        or ((1<>1)) then 90 else 90 end
       else case when ((select xxxxxxxx from students3)
             <>
-- 1237379107
 subq_1.c0) 
        or ((1<>1)) then 90 else 90 end
       end
     >=
-- 1242608872
 case when (select xxxxxxxx from students3)
         &
-- 2040651434
 coalesce(DATEDIFF
-- 1989200801
(
          subq_1.c1,
          null),
        case when subq_1.c1 <=
-- 396473730
 (select xxxxxxxx from students3)
               then VALUES
-- 571876647
(
            subq_1.c2) else VALUES
-- 571876647
(
            subq_1.c2) end
          ) then case when subq_1.c2 is not NULL then 2 else 2 end
       else case when subq_1.c2 is not NULL then 2 else 2 end
       end
    