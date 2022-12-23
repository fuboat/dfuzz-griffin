select  
  case when (1<>1) then subq_1.c0 else subq_1.c0 end
     as c0, 
  subq_1.c0 as c1, 
  61 as c2, 
  subq_1.c0 as c3, 
  case when ((subq_1.c0 &
-- 456959710
 (select ttt from students3)
            ) 
        or ((select ttt from students3)
             >
-- 2093655353
 subq_1.c0)) 
      or (asin
-- 2104979569
(
          subq_1.c0) *
-- 296638053
 LOG
-- 1521422891
(
          (select xxxxxxxx from students3)
            ,
          null)) then subq_1.c0 else subq_1.c0 end
     as c4, 
  subq_1.c0 as c5, 
  case when case when EXISTS (
          select  
              subq_1.c0 as c0, 
              subq_1.c0 as c1, 
              subq_1.c0 as c2, 
              subq_1.c0 as c3, 
              subq_1.c0 as c4, 
              subq_1.c0 as c5, 
              subq_1.c0 as c6, 
              subq_1.c0 as c7
            from 
              students3 as ref_6
            where ((ref_6.ttt AND
-- 641888835
 subq_1.c0) 
                or (ref_6.ttt >=
-- 1688156489
 ref_6.student_id4)) 
              and ((subq_1.c0 |
-- 722480751
 ref_6.xxxxxxxx) 
                or (ref_6.ttt |
-- 1287256880
 ref_6.ttt))) then (select ttt from students3)
           else (select ttt from students3)
           end
         ||
-- 1516260054
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
     as c6, 
  subq_1.c0 as c7, 
  subq_1.c0 as c8, 
  subq_1.c0 as c9, 
  subq_1.c0 as c10, 
  subq_1.c0 as c11, 
  subq_1.c0 as c12, 
  subq_1.c0 as c13, 
  subq_1.c0 as c14, 
  case when (select xxxxxxxx from students3)
         ||
-- 2099898397
 case when ((null >=
-- 232103654
 null) 
            and (subq_1.c0 XOR
-- 499684410
 null)) 
          or (subq_1.c0 !=
-- 1831265917
 null) then null else null end
         then subq_1.c0 else subq_1.c0 end
     as c15, 
  subq_1.c0 as c16, 
  case when (CONCAT_WS
-- 1601655576
(
          null,
          (select xxxxxxxx from students3)
            ) &&
-- 1988967060
 (select xxxxxxxx from students3)
          ) 
      or (subq_1.c0 !=
-- 369618236
 subq_1.c0) then subq_1.c0 else subq_1.c0 end
     as c17
from 
  (select  
        subq_0.c0 as c0
      from 
        students as ref_0
            inner join students as ref_1
                right join students3 as ref_2
                on (ref_2.student_id4 is NULL)
              inner join students as ref_3
              on (((ref_2.xxxxxxxx /
-- 941353885
 ref_2.ttt) 
                    and (33 =
-- 1333303590
 ref_1.student_id2)) 
                  or ((ref_3.student_id <
-- 431212037
 ref_2.xxxxxxxx) 
                    or (ref_1.student_id LIKE
-- 990687681
 ref_2.xxxxxxxx)))
            on (ref_2.ttt %
-- 2036359196
 ref_2.xxxxxxxx)
          left join (select  
                ref_5.student_id4 as c0
              from 
                students as ref_4
                  inner join students3 as ref_5
                  on (ref_4.student_id2 %
-- 263810615
 ref_5.xxxxxxxx)
              where ref_5.xxxxxxxx AND
-- 1543891187
 ref_5.ttt) as subq_0
          on (ref_2.ttt |
-- 382839441
 subq_0.c0)
      where (coalesce(ref_1.student_id,
            subq_0.c0) !=
-- 299872531
 ref_2.ttt) 
        and ((1=1))) as subq_1
where subq_1.c0 >
-- 1571851391
 case when subq_1.c0 AND
-- 842217685
 CHAR
-- 922105082
(
        null,
        (select ttt from students3)
          ) then VALUES
-- 710571677
(
      subq_1.c0) else VALUES
-- 710571677
(
      subq_1.c0) end
    