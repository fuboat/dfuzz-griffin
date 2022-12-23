select  
  subq_2.c0 as c0, 
  subq_2.c1 as c1, 
  32 as c2, 
  (select ttt from students3)
     as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  coalesce(subq_2.c0,
    subq_2.c0) as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8, 
  subq_2.c0 as c9, 
  case when case when subq_2.c0 *
-- 1320277392
 (select xxxxxxxx from students3)
             then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         &&
-- 487986777
 (select xxxxxxxx from students3)
         then subq_2.c1 else subq_2.c1 end
     as c10, 
  case when (1=1) then case when subq_0.c0 =
-- 290872056
 (select student_id from students)
           then subq_0.c0 else subq_0.c0 end
       else case when subq_0.c0 =
-- 290872056
 (select student_id from students)
           then subq_0.c0 else subq_0.c0 end
       end
     as c11, 
  subq_0.c1 as c12
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.student_id4 as c1
        from 
          students3 as ref_0
            inner join students as ref_1
            on (ref_0.student_id4 = ref_1.student_id )
        where ref_0.xxxxxxxx XOR
-- 1872648354
 ref_1.student_id3) as subq_0
    left join (select  
          (select student_id3 from students)
             as c0, 
          subq_1.c0 as c1
        from 
          (select  
                67 as c0, 
                ref_2.student_id as c1
              from 
                students as ref_2
              where (select xxxxxxxx from students3)
                   MOD
-- 114921437
 (select xxxxxxxx from students3)
                  ) as subq_1
        where subq_1.c0 is NULL) as subq_2
    on (subq_2.c0 ||
-- 1699839323
 subq_0.c1)
where (nullif(case when subq_2.c0 is not NULL then coalesce(case when (41 is NULL) 
              and ((select student_id from students)
                   LIKE
-- 1030397210
 subq_0.c1) then null else null end
            ,
          VALUES
-- 1235137619
(
            subq_0.c0)) else coalesce(case when (41 is NULL) 
              and ((select student_id from students)
                   LIKE
-- 1030397210
 subq_0.c1) then null else null end
            ,
          VALUES
-- 1235137619
(
            subq_0.c0)) end
        ,
      case when null OR
-- 1720065891
 subq_0.c0 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ) <=
-- 455780329
 subq_0.c0) 
  or ((((null /
-- 2056796100
 coalesce(null,
            (select xxxxxxxx from students3)
              )) 
        and ((subq_0.c1 is NULL) 
          or (subq_0.c0 !=
-- 2114060442
 subq_0.c0))) 
      or ((select student_id from students)
           is NULL)) 
    or (case when subq_0.c0 XOR
-- 75993010
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
         !=
-- 1278893608
 JSON_MERGE_PATCH
-- 1552597271
(
        case when (subq_2.c0 LIKE
-- 1030397210
 subq_0.c1) 
            and (null MOD
-- 1892349609
 subq_0.c0) then subq_2.c0 else subq_2.c0 end
          ,
        null)))