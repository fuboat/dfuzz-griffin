select  
  subq_1.c0 as c0
from 
  (select  
        (select student_id2 from students)
           as c0, 
        ref_5.student_id as c1
      from 
        (select  
                ref_0.student_id as c0, 
                ref_0.student_id as c1
              from 
                students as ref_0
              where ((select xxxxxxxx from students3)
                     LIKE
-- 1967513926
 (select xxxxxxxx from students3)
                    ) 
                or (ref_0.student_id3 is NULL)) as subq_0
          right join students as ref_1
              inner join students3 as ref_2
                inner join students as ref_3
                on (ref_2.student_id4 = ref_3.student_id )
              on (ref_1.student_id = ref_2.student_id4 )
            inner join students3 as ref_4
                right join students as ref_5
                  left join students as ref_6
                  on (ref_6.student_id2 !=
-- 1804289383
 ref_5.student_id3)
                on (ref_5.student_id <>
-- 1649760492
 ref_6.student_id2)
              inner join students3 as ref_7
              on (ref_5.student_id is NULL)
            on (ref_6.student_id3 =
-- 596516649
 ref_5.student_id2)
          on (subq_0.c1 = ref_3.student_id )
      where (ref_5.student_id2 LIKE
-- 783368690
 7) 
        or (74 is NULL)) as subq_1
where case when (((subq_1.c1 =
-- 596516649
 subq_1.c1) 
          or ((1<>1))) 
        or (cast(null as TEXT) LIKE
-- 1967513926
 (select xxxxxxxx from students3)
            )) 
      or (subq_1.c0 <>
-- 1649760492
 subq_1.c1) then cast(nullif((select xxxxxxxx from students3)
        ,
      case when subq_1.c1 >=
-- 1350490027
 subq_1.c0 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ) as TEXT) else cast(nullif((select xxxxxxxx from students3)
        ,
      case when subq_1.c1 >=
-- 1350490027
 subq_1.c0 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ) as TEXT) end
     LIKE
-- 1967513926
 case when (subq_1.c1 MOD
-- 1365180540
 subq_1.c0) 
      or (case when subq_1.c1 LIKE
-- 1102520059
 (select xxxxxxxx from students3)
               then case when subq_1.c1 is NULL then subq_1.c0 else subq_1.c0 end
             else case when subq_1.c1 is NULL then subq_1.c0 else subq_1.c0 end
             end
           <>
-- 1649760492
 RTRIM
-- 624549797
(
          cast(subq_1.c1 as INT))) then cast(null as TEXT) else cast(null as TEXT) end
    