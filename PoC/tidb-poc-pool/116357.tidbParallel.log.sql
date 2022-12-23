select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3, 
  case when EXISTS (
      select  
          43 as c0, 
          ref_3.student_id as c1
        from 
          students3 as ref_2
            left join students as ref_3
              inner join students3 as ref_4
              on (ref_4.xxxxxxxx *
-- 269441500
 ref_4.xxxxxxxx)
            on (ref_3.student_id &&
-- 402724286
 ref_2.ttt)
        where VALUES
-- 2086888837
(
            ref_2.xxxxxxxx) >=
-- 1242608872
 exp
-- 2134674884
(
            ref_3.student_id)) then subq_0.c1 else subq_0.c1 end
     as c4, 
  subq_0.c0 as c5, 
  nullif(coalesce(subq_0.c1,
      subq_0.c1),
    subq_0.c0) as c6, 
  subq_0.c1 as c7, 
  case when null MOD
-- 12260289
 case when (null ||
-- 765326717
 subq_0.c0) 
          or (subq_0.c1 <>
-- 1642548899
 subq_0.c1) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         then subq_0.c0 else subq_0.c0 end
     as c8, 
  subq_0.c0 as c9, 
  subq_0.c1 as c10, 
  subq_0.c1 as c11, 
  subq_0.c0 as c12, 
  (select student_id4 from students3)
     as c13
from 
  (select  
        DAYNAME
-- 1559382853
(
          ref_0.ttt) as c0, 
        (select student_id2 from students)
           as c1
      from 
        students3 as ref_0
          inner join students as ref_1
          on ((ref_1.student_id3 is not NULL) 
              or (ref_0.student_id4 %
-- 149798315
 ref_0.student_id4))
      where ((ref_1.student_id &
-- 491705403
 ref_0.xxxxxxxx) 
          or ((ref_0.xxxxxxxx >=
-- 777210498
 ref_0.xxxxxxxx) 
            or (ref_0.ttt OR
-- 1184214677
 ref_0.ttt))) 
        and ((1=1))) as subq_0
where case when subq_0.c0 LIKE
-- 655858699
 ATAN2
-- 1730418657
(
        (select ttt from students3)
          ,
        null) then case when EXISTS (
        select  
            subq_0.c1 as c0
          from 
            students as ref_5
          where ((select ttt from students3)
                 XOR
-- 1095966189
 ref_5.student_id3) 
            or (subq_0.c1 <
-- 2086206725
 (select student_id from students)
                )) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       else case when EXISTS (
        select  
            subq_0.c1 as c0
          from 
            students as ref_5
          where ((select ttt from students3)
                 XOR
-- 1095966189
 ref_5.student_id3) 
            or (subq_0.c1 <
-- 2086206725
 (select student_id from students)
                )) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       end
     LIKE
-- 1113502215
 subq_0.c1