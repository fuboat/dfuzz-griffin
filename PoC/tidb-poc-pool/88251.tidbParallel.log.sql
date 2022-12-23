select  
  compress
-- 1474592478
(
    nullif(case when (subq_0.c0 /
-- 2103318776
 (select xxxxxxxx from students3)
              ) 
          or (null <=
-- 1665947468
 (select ttt from students3)
              ) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      null)) as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  coalesce(nullif(subq_0.c0,
      subq_0.c0),
    subq_0.c0) as c4, 
  case when case when (subq_0.c0 is not NULL) 
          and ((select ttt from students3)
               OR
-- 1243439214
 subq_0.c0) then bit_length
-- 1270186431
(
          (select xxxxxxxx from students3)
            ) else bit_length
-- 1270186431
(
          (select xxxxxxxx from students3)
            ) end
         |
-- 524133589
 case when subq_0.c0 LIKE
-- 402903177
 (select ttt from students3)
             then subq_0.c0 else subq_0.c0 end
         then subq_0.c0 else subq_0.c0 end
     as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  case when (((1=1)) 
        and (subq_0.c0 >=
-- 1329132133
 subq_0.c0)) 
      and ((select xxxxxxxx from students3)
           XOR
-- 1204275569
 subq_0.c0) then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  (select student_id from students)
     as c11, 
  coalesce(86,
    subq_0.c0) as c12, 
  DATE_FORMAT
-- 2033261900
(
    subq_0.c0,
    subq_0.c0) as c13, 
  subq_0.c0 as c14, 
  subq_0.c0 as c15, 
  subq_0.c0 as c16, 
  sha1
-- 1963197315
(
    subq_0.c0) as c17
from 
  (select  
        ref_1.student_id3 as c0
      from 
        students as ref_0
          left join students as ref_1
          on ((select student_id2 from students)
                 is NULL)
      where ref_0.student_id <
-- 740759355
 (select xxxxxxxx from students3)
          ) as subq_0
where coalesce(case when (((subq_0.c0 AND
-- 816504794
 (select xxxxxxxx from students3)
                ) 
            or ((subq_0.c0 <
-- 1012502954
 (select ttt from students3)
                  ) 
              and (subq_0.c0 is not NULL))) 
          or (((select ttt from students3)
                 <>
-- 1642548899
 null) 
            and (null %
-- 1131176229
 subq_0.c0))) 
        or ((1<>1)) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ,
    nullif(coalesce(case when ((subq_0.c0 is not NULL) 
              and ((subq_0.c0 is not NULL) 
                or (35 |
-- 345367818
 subq_0.c0))) 
            and (null XOR
-- 1026413173
 (select xxxxxxxx from students3)
                ) then greatest
-- 1566626064
(
            subq_0.c0,
            (select xxxxxxxx from students3)
              ) else greatest
-- 1566626064
(
            subq_0.c0,
            (select xxxxxxxx from students3)
              ) end
          ,
        (select xxxxxxxx from students3)
          ),
      VALUES
-- 311524657
(
        subq_0.c0))) |
-- 74552805
 null