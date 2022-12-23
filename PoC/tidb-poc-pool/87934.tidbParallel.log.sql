select  
  (select ttt from students3)
     as c0, 
  ref_4.student_id2 as c1
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1
        from 
          students as ref_0
        where case when EXISTS (
              select  
                  ref_1.xxxxxxxx as c0, 
                  ref_0.student_id as c1, 
                  (select xxxxxxxx from students3)
                     as c2, 
                  ref_1.xxxxxxxx as c3, 
                  ref_1.xxxxxxxx as c4
                from 
                  students3 as ref_1
                where null ||
-- 217871137
 ref_1.ttt) then ref_0.student_id3 else ref_0.student_id3 end
             is not NULL) as subq_0
    inner join students as ref_2
      right join students as ref_3
        inner join students as ref_4
        on (((1<>1)) 
            and ((ref_4.student_id2 ^
-- 19485054
 ref_3.student_id3) 
              and (((1<>1)) 
                and (((1=1)) 
                  or ((select xxxxxxxx from students3)
                       LIKE
-- 1780172261
 (select xxxxxxxx from students3)
                      )))))
      on (null >=
-- 1034514500
 (select ttt from students3)
            )
    on ((1<>1))
where nullif(case when case when (select xxxxxxxx from students3)
               =
-- 1896306640
 (select xxxxxxxx from students3)
               then nullif(null,
            null) else nullif(null,
            null) end
           XOR
-- 1930772757
 (select xxxxxxxx from students3)
           then LEAST
-- 2137288709
(
        ref_2.student_id2,
        IS_IPV4_MAPPED
-- 607382700
(
          ref_4.student_id2)) else LEAST
-- 2137288709
(
        ref_2.student_id2,
        IS_IPV4_MAPPED
-- 607382700
(
          ref_4.student_id2)) end
      ,
    coalesce(case when ((1=1)) 
          and ((1=1)) then case when (ref_4.student_id &
-- 752392754
 ref_4.student_id3) 
            or (ref_2.student_id is NULL) then null else null end
           else case when (ref_4.student_id &
-- 752392754
 ref_4.student_id3) 
            or (ref_2.student_id is NULL) then null else null end
           end
        ,
      nullif((select xxxxxxxx from students3)
          ,
        null))) ||
-- 217871137
 VALUES
-- 1424415507
(
    ref_2.student_id)