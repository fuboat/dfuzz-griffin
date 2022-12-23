select  
  case when ((54 is NULL) 
        or (ref_0.student_id3 is NULL)) 
      or (UUID_TO_BIN
-- 2031227338
(
          null,
          subq_0.c0) &
-- 1726579530
 case when (select ttt from students3)
               &&
-- 1052646493
 (select student_id from students)
               then (select ttt from students3)
             else (select ttt from students3)
             end
          ) then (select student_id2 from students)
       else (select student_id2 from students)
       end
     as c0, 
  subq_0.c0 as c1, 
  ref_0.student_id3 as c2, 
  subq_0.c0 as c3, 
  (select student_id4 from students3)
     as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  ref_0.student_id3 as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  case when (WEEK
-- 162683120
(
          null,
          null) ^
-- 169916240
 (select xxxxxxxx from students3)
          ) 
      and ((select xxxxxxxx from students3)
           XOR
-- 78432299
 ref_0.student_id2) then ref_0.student_id3 else ref_0.student_id3 end
     as c11, 
  case when (EXISTS (
        select  
            subq_0.c0 as c0
          from 
            students3 as ref_2
          where ref_0.student_id2 *
-- 1988967060
 ref_0.student_id3)) 
      and (ref_0.student_id3 *
-- 373768766
 case when EXISTS (
            select  
                ref_3.student_id3 as c0
              from 
                students as ref_3
              where (1=1)) then null else null end
          ) then ref_0.student_id3 else ref_0.student_id3 end
     as c12, 
  ref_0.student_id2 as c13, 
  subq_0.c0 as c14, 
  ref_0.student_id2 as c15, 
  subq_0.c0 as c16, 
  (select student_id from students)
     as c17, 
  case when ((select xxxxxxxx from students3)
           >
-- 560130791
 ref_0.student_id3) 
      or (ref_0.student_id ||
-- 266510489
 null) then (select student_id3 from students)
       else (select student_id3 from students)
       end
     as c18, 
  ref_0.student_id as c19, 
  ref_0.student_id as c20, 
  nullif(ref_0.student_id,
    ref_0.student_id3) as c21, 
  subq_0.c0 as c22, 
  subq_0.c0 as c23
from 
  students as ref_0
    left join (select  
          ref_1.student_id as c0
        from 
          students as ref_1
        where ref_1.student_id2 is NULL) as subq_0
    on (null !=
-- 348132501
 case when ref_0.student_id3 ||
-- 227068632
 ref_0.student_id2 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          )
where subq_0.c0 |
-- 1799906078
 JSON_LENGTH
-- 910027536
(
    VALUES
-- 529106038
(
      ref_0.student_id2),
    (select xxxxxxxx from students3)
      )