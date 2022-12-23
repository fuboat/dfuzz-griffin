select  
  subq_0.c0 as c0, 
  nullif(subq_0.c1,
    subq_0.c0) as c1, 
  subq_0.c2 as c2, 
  case when (subq_0.c2 %
-- 2052854602
 subq_0.c2) 
      or ((subq_0.c1 is not NULL) 
        or (EXISTS (
          select  
              subq_0.c2 as c0, 
              ref_6.ttt as c1, 
              ref_6.student_id4 as c2, 
              subq_0.c0 as c3, 
              (select student_id from students)
                 as c4, 
              ref_6.xxxxxxxx as c5, 
              subq_0.c3 as c6, 
              subq_0.c3 as c7, 
              subq_0.c2 as c8, 
              ref_6.xxxxxxxx as c9
            from 
              students3 as ref_6
            where EXISTS (
              select  
                  ref_6.xxxxxxxx as c0, 
                  ref_7.xxxxxxxx as c1, 
                  ref_6.xxxxxxxx as c2, 
                  46 as c3, 
                  ref_6.student_id4 as c4, 
                  subq_0.c3 as c5, 
                  ref_7.xxxxxxxx as c6, 
                  subq_0.c0 as c7
                from 
                  students3 as ref_7
                where ((select xxxxxxxx from students3)
                       &&
-- 376358898
 ref_6.ttt) 
                  or (ref_6.ttt /
-- 1952822940
 ref_6.xxxxxxxx))))) then subq_0.c3 else subq_0.c3 end
     as c3, 
  subq_0.c3 as c4, 
  case when (UUID_TO_BIN
-- 1967020934
(
          subq_0.c3) ||
-- 419237027
 subq_0.c3) 
      or (subq_0.c2 OR
-- 1336573917
 case when subq_0.c3 is NULL then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ) then subq_0.c1 else subq_0.c1 end
     as c5, 
  subq_0.c3 as c6
from 
  (select  
        (select student_id from students)
           as c0, 
        ref_4.student_id4 as c1, 
        ref_3.ttt as c2, 
        ref_0.student_id2 as c3
      from 
        students as ref_0
                inner join students as ref_1
                on (EXISTS (
                    select  
                        ref_1.student_id3 as c0, 
                        ref_2.student_id3 as c1
                      from 
                        students as ref_2
                      where null >=
-- 346890982
 null))
              inner join students3 as ref_3
              on ((ref_3.ttt ^
-- 1117667944
 ref_1.student_id) 
                  or ((ref_3.ttt >=
-- 1882322541
 ref_0.student_id2) 
                    or ((1=1))))
            left join students3 as ref_4
            on (ref_0.student_id = ref_4.student_id4 )
          right join students as ref_5
          on (ref_0.student_id3 = ref_5.student_id )
      where ref_0.student_id2 |
-- 1044574246
 VALUES
-- 1499833713
(
          ref_0.student_id3)) as subq_0
where case when (select student_id4 from students3)
         >=
-- 224170893
 atan2
-- 1292175400
(
        subq_0.c3,
        case when null <
-- 545320585
 subq_0.c1 then case when (subq_0.c2 &
-- 204439060
 subq_0.c1) 
              or (subq_0.c1 %
-- 522665740
 subq_0.c0) then null else null end
             else case when (subq_0.c2 &
-- 204439060
 subq_0.c1) 
              or (subq_0.c1 %
-- 522665740
 subq_0.c0) then null else null end
             end
          ) then case when nullif(acos
-- 720528026
(
            subq_0.c1),
          null) ^
-- 1819919772
 (select xxxxxxxx from students3)
           then null else null end
       else case when nullif(acos
-- 720528026
(
            subq_0.c1),
          null) ^
-- 1819919772
 (select xxxxxxxx from students3)
           then null else null end
       end
     >
-- 94154073
 subq_0.c1