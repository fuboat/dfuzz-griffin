select  
  subq_0.c1 as c0, 
  case when EXISTS (
      select  
          subq_1.c1 as c0, 
          subq_0.c0 as c1, 
          subq_0.c1 as c2, 
          subq_0.c1 as c3, 
          subq_0.c2 as c4, 
          subq_1.c0 as c5
        from 
          (select  
                ref_6.student_id3 as c0, 
                subq_0.c0 as c1
              from 
                students as ref_6
              where ((1=1)) 
                or (ref_6.student_id <
-- 1544617505
 (select ttt from students3)
                    )) as subq_1
        where subq_0.c0 OR
-- 1788014412
 case when EXISTS (
              select  
                  subq_1.c0 as c0, 
                  subq_0.c1 as c1
                from 
                  students as ref_7
                where (select ttt from students3)
                     <
-- 1096689772
 null) then (select ttt from students3)
               else (select ttt from students3)
               end
            ) then subq_0.c2 else subq_0.c2 end
     as c1, 
  subq_0.c0 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c1 as c5, 
  (select student_id from students)
     as c6, 
  subq_0.c0 as c7, 
  case when ((((null =
-- 1555319301
 (select ttt from students3)
                ) 
            or (subq_0.c0 AND
-- 677870460
 subq_0.c1)) 
          or ((1<>1))) 
        or (case when ((subq_0.c1 is not NULL) 
                or (null MOD
-- 1586903190
 null)) 
              or (subq_0.c2 =
-- 1756915667
 (select ttt from students3)
                  ) then (select ttt from students3)
               else (select ttt from students3)
               end
             &
-- 939819582
 null)) 
      and (((null /
-- 1782436840
 subq_0.c0) 
          and ((subq_0.c0 is not NULL) 
            and (subq_0.c0 /
-- 1605894428
 subq_0.c0))) 
        or (case when ((select ttt from students3)
                   LIKE
-- 777720504
 null) 
              and ((null |
-- 151519934
 subq_0.c1) 
                or (subq_0.c0 ^
-- 738393740
 (select xxxxxxxx from students3)
                    )) then (select ttt from students3)
               else (select ttt from students3)
               end
             |
-- 1338299904
 null)) then subq_0.c0 else subq_0.c0 end
     as c8, 
  subq_0.c2 as c9, 
  subq_0.c1 as c10, 
  subq_0.c2 as c11
from 
  (select  
        ref_2.student_id as c0, 
        ref_5.student_id as c1, 
        ref_5.student_id3 as c2
      from 
        students as ref_0
              right join students as ref_1
                left join students as ref_2
                  right join students as ref_3
                  on (((1<>1)) 
                      or (ref_3.student_id3 <=
-- 1470503465
 (select ttt from students3)
                          ))
                on (null !=
-- 1957747793
 ref_2.student_id3)
              on ((select ttt from students3)
                     LIKE
-- 1387036159
 (select ttt from students3)
                    )
            left join students as ref_4
            on ((1=1))
          inner join students as ref_5
          on (ref_4.student_id = ref_5.student_id )
      where (select ttt from students3)
           is NULL) as subq_0
where case when (select xxxxxxxx from students3)
         OR
-- 530498338
 case when subq_0.c2 |
-- 606199759
 null then case when null <>
-- 298625210
 null then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when null <>
-- 298625210
 null then (select ttt from students3)
             else (select ttt from students3)
             end
           end
         then concat
-- 1663925721
(
      null,
      subq_0.c2) else concat
-- 1663925721
(
      null,
      subq_0.c2) end
     ||
-- 524305153
 nullif(coalesce(null,
      VALUES
-- 1791559189
(
        subq_0.c1)),
    null)