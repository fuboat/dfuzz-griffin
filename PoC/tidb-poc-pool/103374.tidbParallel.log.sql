select  
  subq_1.c0 as c0, 
  subq_1.c0 as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  subq_1.c0 as c4, 
  nullif(subq_1.c0,
    subq_1.c0) as c5, 
  case when ((subq_1.c0 &&
-- 1633108117
 subq_1.c0) 
        and ((null =
-- 1335939811
 null) 
          and ((1<>1)))) 
      and ((select ttt from students3)
           ||
-- 765326717
 (select student_id from students)
          ) then subq_1.c0 else subq_1.c0 end
     as c6, 
  subq_1.c0 as c7, 
  case when (case when ((null LIKE
-- 860516127
 subq_1.c0) 
              and (subq_1.c0 is not NULL)) 
            or (((select xxxxxxxx from students3)
                   !=
-- 336465782
 (select ttt from students3)
                  ) 
              or ((select ttt from students3)
                   LIKE
-- 1812282134
 null)) then case when (select ttt from students3)
                 <>
-- 1967681095
 null then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when (select ttt from students3)
                 <>
-- 1967681095
 null then (select ttt from students3)
               else (select ttt from students3)
               end
             end
           LIKE
-- 1812282134
 (select ttt from students3)
          ) 
      or ((null <
-- 87755422
 null) 
        or (subq_1.c0 >=
-- 1129033333
 subq_1.c0)) then subq_1.c0 else subq_1.c0 end
     as c8, 
  subq_1.c0 as c9
from 
  (select  
        subq_0.c2 as c0
      from 
        students as ref_0
              right join students as ref_1
                inner join students as ref_2
                  right join students as ref_3
                  on ((1=1))
                on ((1=1))
              on (((select ttt from students3)
                       MOD
-- 410409117
 (select ttt from students3)
                      ) 
                  and (ref_3.student_id3 <
-- 968338082
 48))
            inner join students3 as ref_4
            on ((select xxxxxxxx from students3)
                   <>
-- 1469262009
 52)
          left join (select  
                ref_5.student_id2 as c0, 
                ref_5.student_id3 as c1, 
                ref_5.student_id3 as c2, 
                ref_5.student_id2 as c3
              from 
                students as ref_5
              where ref_5.student_id2 &
-- 1889947178
 (select ttt from students3)
                  ) as subq_0
          on (ref_0.student_id = subq_0.c0 )
      where ref_4.xxxxxxxx |
-- 845563291
 ref_3.student_id3) as subq_1
where (VALUES
-- 30817357
(
      subq_1.c0) OR
-- 2137100237
 (select xxxxxxxx from students3)
      ) 
  or (nullif((select ttt from students3)
        ,
      case when ((1<>1)) 
          or (subq_1.c0 *
-- 168002245
 (select ttt from students3)
              ) then case when (subq_1.c0 >
-- 1548348142
 null) 
            and (EXISTS (
              select  
                  subq_1.c0 as c0
                from 
                  students as ref_6
                where (1=1))) then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when (subq_1.c0 >
-- 1548348142
 null) 
            and (EXISTS (
              select  
                  subq_1.c0 as c0
                from 
                  students as ref_6
                where (1=1))) then (select ttt from students3)
             else (select ttt from students3)
             end
           end
        ) OR
-- 885799631
 JSON_MERGE_PRESERVE
-- 2030678241
(
      null,
      null))